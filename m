From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tetrio-plus: add darwin support
Date: Thu, 31 Dec 2026 13:23:51 +0000
Message-ID: <609806.rc5109492958@nixpkgs.nixlore.dev>
In-Reply-To: <609806.patch.430326299d37@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev> <609806.patch.430326299d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806#discussion_r5109492958
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231132351.Eq9gkkg99hE9EDZ16faYNThFIo_jO6ooYcx11qk53Ew@z>

> diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
> @@ -23,9 +23,11 @@ let
> [...]
>      };
> -    aarch64-darwin = fetchurl {
> +    aarch64-darwin = fetchzip {
>        url = "https://tetr.io/about/desktop/builds/${version}/TETR.IO%20Setup%20arm64.dmg";
> -      hash = "sha256-muqL1GUM27XdPzeFpYfOjXvuD7V0i5RsIMcxb3nmwm8=";
> +      hash = "sha256-pwE18m37v6jTkg738Yy2S2Fo4b6ThiCKS8SrE8zRwhI=";
> +      nativeBuildInputs = [ _7zz ];
> +      stripRoot = false;

```suggestion
      hash = "sha256-KDWE+cizUwH6nZeu4gUYrqZnqwu1AaddKFjObHF+yus=";
      nativeBuildInputs = [ _7zz ];
      stripRoot = false;
      # remove symlink into build directory
      postFetch = ''
            rm "$out/Applications"
      '';
```
This should make the build reproducible (I got this hash on Linux)
