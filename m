From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: more reproducible builds
Date: Fri, 02 Dec 2016 13:10:26 +0000
Message-ID: <20856.rc90639091@nixpkgs.nixlore.dev>
In-Reply-To: <20856.patch.f0974e1e5866@nixpkgs.nixlore.dev>
References: <20856@nixpkgs.nixlore.dev> <20856.patch.f0974e1e5866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20856#discussion_r90639091
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.5/qtbase/setup-hook.sh b/pkgs/development/libraries/qt-5/5.5/qtbase/setup-hook.sh
> @@ -91,7 +91,7 @@ _qtSetQmakePath() {
>  
>  if [ -z "$NIX_QT5_TMP" ]; then
>      if [ -z "$NIX_QT_SUBMODULE" ]; then
> -        NIX_QT5_TMP=$(mktemp -d)
> +        NIX_QT5_TMP=$(pwd)/__nix_qt5__

@avnik Please confirm that it is still possible to use nix-shell multiple times from the same directory, i.e.
```
nix-shell -A qt55.qtsvg
exit
nix-shell -A qt55.qtsvg
```
I think this will fail. You may need to add `rm -fr "$NIX_QT5_TMP"` after this line.
