From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 15:35:56 +0000
Message-ID: <576743.rc4371367944@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4370695133@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4370695133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371367944
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025153556.IgAlZS7x8Pt_SwPihw_gMT3z7NvaqMMt2BO57mbAFWc@z>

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

I messed around and this seems to work:

Code
```nix
  linkGrammars = writers.writePython3Bin "mitos-link-grammars" { } ''
    import os
    import sys
    import tomllib

    out, ext, languages_toml, *grammars = sys.argv[1:]

    with open(languages_toml, "rb") as f:
        config = tomllib.load(f)
    excluded = config.get("use-grammars", {}).get("except", [])

    built = dict()
    for entry in grammars:
        language, path = entry.split("==", 1)
        built[language.replace("_", "-")] = path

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

  grammarsRuntime =
    runCommand "mitos-grammars"
      {
        ext = stdenv.hostPlatform.extensions.sharedLibrary;
      }
      ''
        ${lib.getExe linkGrammars} $out $ext ${mitos-unwrapped.src}/languages.toml ${
          lib.concatStringsSep " " (
            lib.mapAttrsToList (_: grammar: "${grammar.language}==${grammar}") grammars
          )
        }
      '';

```
Feel free to not use this if you think it's unreadable.
