From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 06:35:33 +0000
Message-ID: <33474.rc160041845@nixpkgs.nixlore.dev>
In-Reply-To: <33474.r87091478@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev> <33474.r87091478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#discussion_r160041845
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
>  
>    # If architecture-dependent MO files aren't available, they're generated
>    # during build, so we need gettext for cross-builds.
> +  crossAttrs.nativeBuildInputs = [ gettext buildPackages.stdenv.cc ];

Need to get rid of cross attrs and some other things. I can force push to fix or just skip for now.
