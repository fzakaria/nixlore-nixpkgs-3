From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreclr: fix build with glibc 2.26
Date: Fri, 10 Nov 2017 18:02:49 +0000
Message-ID: <31484.rc150300868@nixpkgs.nixlore.dev>
In-Reply-To: <31484.patch.468a6b62b204@nixpkgs.nixlore.dev>
References: <31484@nixpkgs.nixlore.dev> <31484.patch.468a6b62b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31484#discussion_r150300868
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
> @@ -27,6 +28,14 @@ stdenv.mkDerivation rec {
>      sha256 = "16z58ix8kmk8csfy5qsqz8z30czhrap2vb8s8vdflmbcfnq31jcw";
>    };
>  
> +  patches = [
> +    (fetchurl {

Use `fetchpatch` for patches, because the formatting of GitHub-generated patches changes over time, and `fetchpatch` removes the changing bits.
