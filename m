From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Thu, 23 May 2019 19:50:32 +0000
Message-ID: <58715.rc287107368@nixpkgs.nixlore.dev>
In-Reply-To: <58715.rc280557873@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev> <58715.rc280557873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#discussion_r287107368
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ ];
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = stdenv.hostPlatform.isMusl;

@grahamc @edolstra how do we proceed from here? In my experience these tests didn't work for regular platforms even before this change (though not sure why; does NixOS CI periodically rebuild packages to validate it still works, incl. tests?)
