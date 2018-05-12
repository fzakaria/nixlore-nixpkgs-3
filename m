From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: unset $name in install script
Date: Sat, 12 May 2018 21:32:45 +0000
Message-ID: <40409.rc187783709@nixpkgs.nixlore.dev>
In-Reply-To: <40409.patch.70ef1faa253d@nixpkgs.nixlore.dev>
References: <40409@nixpkgs.nixlore.dev> <40409.patch.70ef1faa253d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40409#discussion_r187783709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/materia-theme/default.nix b/pkgs/misc/themes/materia-theme/default.nix
> @@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      patchShebangs install.sh
>      sed -i install.sh \
> +      -e "/^THEME_NAME=.*/a unset name" \

A little bit less intrusive would be:

```bash
(
  unset name # used internally by installation script
  ./install --dest $out/share/themes
)
```
