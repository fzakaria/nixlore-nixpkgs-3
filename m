From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt4: Fix Darwin build
Date: Tue, 10 Oct 2017 19:39:49 +0000
Message-ID: <30238.rc143831231@nixpkgs.nixlore.dev>
In-Reply-To: <30238.rc143827459@nixpkgs.nixlore.dev>
References: <30238@nixpkgs.nixlore.dev> <30238.rc143827459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30238#discussion_r143831231
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -164,7 +164,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ perl pkgconfig which ];
>  
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = stdenv.isDarwin;

I'm pretty it still only used one build process with it enabled now that I think about it.
Reverted. Should I rebase? apparently the original commit has a formatting change
