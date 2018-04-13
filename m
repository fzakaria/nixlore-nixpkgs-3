From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Fri, 13 Apr 2018 07:50:12 +0000
Message-ID: <38826.rc181309668@nixpkgs.nixlore.dev>
In-Reply-To: <38826.rc181191100@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev> <38826.rc181191100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#discussion_r181309668
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ tcl readline libffi python3 bison flex ];
> +  buildInputs = [ gcc tcl readline libffi python3 bison flex ];

I guess you should ask the authors…

There is a “config-clang” target in the makefile, but I did not manage to get the build go through (I got an error related to C++ header files). Should I investigate further or is the work-around of using GCC acceptable?
