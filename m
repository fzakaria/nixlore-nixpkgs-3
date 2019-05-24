From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] x265: 2.9 -> 3.0
Date: Fri, 24 May 2019 17:57:27 +0000
Message-ID: <61103.rc287461119@nixpkgs.nixlore.dev>
In-Reply-To: <61103.r241860386@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev> <61103.r241860386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103#discussion_r287461119
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -1,4 +1,5 @@
> -{ stdenv, fetchurl, fetchpatch, cmake, yasm
> +{ stdenv, fetchurl, fetchpatch, cmake, nasm, numactl
> +, numaSupport ? !stdenv.isDarwin # Enabled by default, unless is darwin

```suggestion
, numaSupport ? stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64)  # Enabled by default on NUMA platforms
```
To mirror `numactl` availability. It's not just Darwin that miss it but also ARMv7, ...
