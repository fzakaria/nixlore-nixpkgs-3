From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 01:13:09 +0000
Message-ID: <29028.rc137151772@nixpkgs.nixlore.dev>
In-Reply-To: <29028.patch.10b2bb82882b@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.patch.10b2bb82882b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137151772
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -100,8 +102,10 @@ stdenv.mkDerivation rec {
>      rm -rf ffmpeg
>    '';
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

Since when is this an API? No results in `git grep`...
