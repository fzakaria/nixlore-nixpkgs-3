From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update supervise, supervise_api
Date: Thu, 04 Jan 2018 19:22:46 +0000
Message-ID: <33144.rc159734351@nixpkgs.nixlore.dev>
In-Reply-To: <33144.rc159024883@nixpkgs.nixlore.dev>
References: <33144@nixpkgs.nixlore.dev> <33144.rc159024883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33144#discussion_r159734351
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/supervise/default.nix b/pkgs/tools/system/supervise/default.nix
> @@ -1,22 +1,15 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>  
>    name = "supervise-${version}";
> -  version = "1.0.0";
> +  version = "1.1.0";
>  
> -  src = fetchFromGitHub {

There's no way to fetch the release tarball using fetchFromGithub. Ignore the fact that the release tarball (which is an opaque artifact which is not automatically derivable from the Git repo) is hosted on Github, the release tarball might as well be from anywhere else.
