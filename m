From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Thu, 12 Apr 2018 19:09:18 +0000
Message-ID: <38826.rc181191100@nixpkgs.nixlore.dev>
In-Reply-To: <38826.patch.f13cb56360cb@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev> <38826.patch.f13cb56360cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#discussion_r181191100
X-GitHub-Login: LnL7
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

Why does this need gcc?
