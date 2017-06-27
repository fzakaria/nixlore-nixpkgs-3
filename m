From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Tue, 27 Jun 2017 17:13:47 +0000
Message-ID: <26897.rc124337860@nixpkgs.nixlore.dev>
In-Reply-To: <26897.patch.b73a862f1777@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev> <26897.patch.b73a862f1777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#discussion_r124337860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optional (mouseSupport && stdenv.isLinux) gpm;
>  
>    preConfigure = ''
> +    # These paths end up in the default lookup chain.
> +    export TERMINFO_DIRS=/etc/terminfo

Is this a mass rebuild? If yes, `staging` might be appropriate.
