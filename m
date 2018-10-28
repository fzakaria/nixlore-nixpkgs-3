From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Sun, 28 Oct 2018 04:32:24 +0000
Message-ID: <48496.rc228733981@nixpkgs.nixlore.dev>
In-Reply-To: <48496.rc227962143@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev> <48496.rc227962143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#discussion_r228733981
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, pkgconfig, flex, bison
> +, llvmPackages, kernel, linuxHeaders, elfutils, libelf, bcc
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "bpftrace-${version}";
> +  version = "git-2018-10-16";

Thanks, fixed.
