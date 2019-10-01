From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcerf: 1.5 -> 1.13
Date: Tue, 01 Oct 2019 15:14:40 +0000
Message-ID: <69218.rc330116135@nixpkgs.nixlore.dev>
In-Reply-To: <69218.patch.447e19f5e1eb@nixpkgs.nixlore.dev>
References: <69218@nixpkgs.nixlore.dev> <69218.patch.447e19f5e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69218#discussion_r330116135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcerf/default.nix b/pkgs/development/libraries/libcerf/default.nix
> @@ -1,16 +1,19 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libcerf";
> +  version = "v1.13";
>  
>    src = fetchurl {
> -    url = "http://apps.jcns.fz-juelich.de/src/libcerf/libcerf-1.5.tgz";
> -    sha256 = "11jwr8ql4a9kmv04ycgwk4dsqnlv4l65a8aa0x1i3y7zwx3w2vg3";
> +    url = "https://jugit.fz-juelich.de/mlz/libcerf/-/archive/${version}/libcerf-${version}.tar.gz";

```suggestion
    url = "https://jugit.fz-juelich.de/mlz/libcerf/-/archive/v${version}/libcerf-v${version}.tar.gz";
```
