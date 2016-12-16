From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ior: init at 3.0.1
Date: Fri, 16 Dec 2016 10:40:59 +0000
Message-ID: <21187.rc92789275@nixpkgs.nixlore.dev>
In-Reply-To: <21187.patch.8f3e3d257642@nixpkgs.nixlore.dev>
References: <21187@nixpkgs.nixlore.dev> <21187.patch.8f3e3d257642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21187#discussion_r92789275
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ior/default.nix b/pkgs/tools/system/ior/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  preConfigure = "./bootstrap";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.nersc.gov/users/computational-systems/cori/nersc-8-procurement/trinity-nersc-8-rfp/nersc-8-trinity-benchmarks/ior/";
> +    description = "Parallel file system I/O performance test";
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;

As this fails on Darwin (https://travis-ci.org/NixOS/nixpkgs/jobs/184333404#L668-L672), maybe use platforms.linux here for now?
