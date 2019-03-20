From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Wed, 20 Mar 2019 14:19:16 +0000
Message-ID: <57027.rc267362033@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc266494227@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc266494227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r267362033
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgdata/default.nix b/pkgs/development/libraries/libgdata/default.nix
> @@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
>      sha256 = "0fj54yqxdapdppisqm1xcyrpgcichdmipq0a0spzz6009ikzgi45";
>    };
>  
> -  NIX_CFLAGS_COMPILE = "-I${gnome3.libsoup.dev}/include/libsoup-gnome-2.4/ -I${gcr}/include/gcr-3 -I${gcr}/include/gck-1";

The build warned a bunch about `${gcr}/include` not existing (it in dev now). So seeing that the line was pretty old and didn't work as intended I tried removing it to see if the build worked without, so I assume it has been fixed upstream. Should've said so in the commit.
