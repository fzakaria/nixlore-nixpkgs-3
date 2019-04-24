From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 15:37:19 +0000
Message-ID: <60166.rc278189674@nixpkgs.nixlore.dev>
In-Reply-To: <60166.patch.c81e91d4e2da@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev> <60166.patch.c81e91d4e2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#discussion_r278189674
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -133,7 +133,6 @@ stdenv.mkDerivation rec {
>      ++ (with darwin.apple_sdk.frameworks; optionals stdenv.isDarwin [ Cocoa OpenGL ])
>      ;
>  
> -  configurePlatforms = [ ];

Don't these fail on the build flag?
