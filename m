From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Sun, 20 Dec 2026 12:29:36 +0000
Message-ID: <603606.rc4992950251@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.37d7709b6ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4992950251
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220122936.mczi1s_NNAZV5IvF3u4vUFwKIEFUD-Jh5fKmy_EYP9M@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,370 @@
> [...]
> -    for f in $(find node_modules -path "*/app-builder-lib/out/codeSign/macCodeSign.js" -type f 2>/dev/null); do
> -      substituteInPlace "$f" \
> -        --replace-fail "async function getValidIdentities" \
> -        "async function getValidIdentities() { return []; }; async function getValidIdentities_DISABLED"
> -    done
> -  '';
> +      # Mirror fallback matching crates/terminal/build.rs prefetch_arocc.
> +      ${lib.getExe zig_0_17} fetch "${aroccGithub}" || true

```suggestion
      zig fetch "${aroccGithub}" || true
```
And below. Otherwise I don't get why zig is in nativeBuildInputs
