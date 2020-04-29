From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Wed, 29 Apr 2020 12:51:41 +0000
Message-ID: <86317.rc417289582@nixpkgs.nixlore.dev>
In-Reply-To: <86317@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#discussion_r417289582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -34,13 +34,15 @@ mkDerivation (args // {
> [...]
>    postFixup = ''
>      if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
>          find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
>              sed -i "$pc" \
>                  -e "/^prefix=/ c prefix=''${!outputLib}" \
>                  -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
> -                -e "/^includedir=/ c includedir=''${!outputDev}/include"
> +                -e "/^includedir=/ c includedir=''${!outputDev}/include" \

This is werid. Multiple outputs setup hook should already handle this:

https://github.com/NixOS/nixpkgs/blob/f3ce7c5582c1a71baf133e6e85e8517e162abc50/pkgs/build-support/setup-hooks/multiple-outputs.sh#L161-L164
