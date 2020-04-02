From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: install missing libraries for nvprof
Date: Thu, 02 Apr 2020 14:45:53 +0000
Message-ID: <83291.rc402370956@nixpkgs.nixlore.dev>
In-Reply-To: <83291.rc399834890@nixpkgs.nixlore.dev>
References: <83291@nixpkgs.nixlore.dev> <83291.rc399834890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83291#discussion_r402370956
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -135,6 +135,7 @@ stdenv.mkDerivation rec {
>      rm -f $out/lib64/libOpenCL*
>      ${lib.optionalString (lib.versionAtLeast version "10.1") ''
>        mv $out/lib64 $out/lib
> +      cp $out/extras/CUPTI/lib64/libcupti* $out/lib

In this case I'm cp/mv'ing from $out to $out. And this leaves an orphan directory. Either way, commit updated.
