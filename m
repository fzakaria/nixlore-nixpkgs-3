From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Wed, 29 Apr 2020 13:18:33 +0000
Message-ID: <86317.rc417306480@nixpkgs.nixlore.dev>
In-Reply-To: <86317.rc417289582@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev> <86317.rc417289582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#discussion_r417306480
X-GitHub-Login: xbreak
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

That change in `qtModule.nix` is [3 years old](https://github.com/NixOS/nixpkgs/commit/fe0ab944db2176e6757ae89aeebea16ab8dc69d0#diff-88c589c484358b9563a1084ccf34fb69R43), so maybe it's superfluous now. 

I made a quick test and the results does indeed seem fine without it. It's however unrelated to what I'm trying to accomplish.
