From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 03:31:48 +0000
Message-ID: <29028.rc137164392@nixpkgs.nixlore.dev>
In-Reply-To: <29028.rc137151772@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.rc137151772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137164392
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -100,8 +102,10 @@ stdenv.mkDerivation rec {
>      rm -rf ffmpeg
>    '';
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

That is my mistake. This is an API I intended to add, but hadn't yet. This change was not supposed to make this PR. It didn't affect the native build so I didn't notice.
