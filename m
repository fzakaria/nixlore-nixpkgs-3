From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x265: 2.7 -> 2.9
Date: Thu, 01 Nov 2018 13:54:31 +0000
Message-ID: <49540.rc230048768@nixpkgs.nixlore.dev>
In-Reply-To: <49540.patch.b441e19a7540@nixpkgs.nixlore.dev>
References: <49540@nixpkgs.nixlore.dev> <49540.patch.b441e19a7540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49540#discussion_r230048768
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -16,14 +16,14 @@ in
> [...]
>    name = "x265-${version}";
> -  version = "2.7";
> +  version = "2.9";
>  
>    src = fetchurl {
>      urls = [
>        "http://get.videolan.org/x265/x265_${version}.tar.gz"
>        "https://github.com/videolan/x265/archive/${version}.tar.gz"

GitHub archive tarballs are not stable over time. Once it gets regenerated the expected SHA hash won't match.

As an alternative URL we could instead use one of:
`http://ftp.videolan.org/pub/videolan/x265/x265_2.9.tar.gz`
`ftp://ftp.videolan.org/pub/videolan/x265/x265_2.9.tar.gz`
`https://bitbucket.org/multicoreware/x265/downloads/x265_2.9.tar.gz`
