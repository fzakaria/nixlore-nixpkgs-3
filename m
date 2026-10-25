From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 16:23:23 +0000
Message-ID: <576743.rc4371504213@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4370695133@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4370695133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371504213
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025162323.szvl2HAZjpjIu9N4t8Gsd-En5xwgOMT69jJksnpzZI4@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +        ${lib.concatMapAttrsStringSep "\n" (
> +          _: grammar:
> +          let
> +            file = "$out/grammars/${lib.replaceStrings [ "_" ] [ "-" ] grammar.language}$ext";
> +          in
> +          ''
> +            install -D ${grammar}/parser ${file}
> +            ${lib.getExe removeReferencesTo} -t ${grammar} ${file}

```nix
  # mitos loads grammars/<exact languages.toml name>, but nixpkgs' names mix
  # `-` and `_`; match on the `-` form and link each one under its real name,
  # failing on any grammar mitos uses that we didn't build
  linkGrammars = writers.writePython3Bin "mitos-link-grammars" { } ''
    import os
    import sys
    import tomllib

    # args: output dir, library extension, languages.toml, then one
    # <language>==<store path> per built grammar
    out, ext, languages_toml, *grammars = sys.argv[1:]

    # grammars mitos wants, minus the ones it opts out of
    with open(languages_toml, "rb") as f:
        config = tomllib.load(f)
    excluded = config.get("use-grammars", {}).get("except", [])

    # index built grammars by their `-` name, the only form both sides share
    built = {}
    for entry in grammars:
        language, path = entry.split("==", 1)
        key = language.replace("_", "-")
        # fail on duplicates: two grammars with the same `-` name
        # (e.g. foo_bar and foo-bar) would silently overwrite each other
        if key in built:
            sys.exit(f"two grammars normalize to {key}")
        built[key] = path

    # link every wanted grammar under its exact languages.toml name
    grammars_dir = os.path.join(out, "grammars")
    os.makedirs(grammars_dir)
    for grammar in config["grammar"]:
        name = grammar["name"]
        if name in excluded:
            continue
        path = built.get(name.replace("_", "-"))
        if path is None:
            sys.exit(f"grammar {name} from languages.toml was not built")
        os.symlink(path + "/parser", os.path.join(grammars_dir, name + ext))
  '';

```
