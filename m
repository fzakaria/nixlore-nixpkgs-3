From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: make gcc dependency explicit
Date: Sat, 17 Mar 2018 12:53:53 +0000
Message-ID: <37165.rc175257255@nixpkgs.nixlore.dev>
In-Reply-To: <37165.r104765569@nixpkgs.nixlore.dev>
References: <37165@nixpkgs.nixlore.dev> <37165.r104765569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37165#discussion_r175257255
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/spass/default.nix b/pkgs/applications/science/logic/spass/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = ".";
>  
> -  nativeBuildInputs = [ bison flex ];
> +  nativeBuildInputs = [ bison flex gcc ];

This almost never works, using gccStdenv is the correct way to build a package with gcc on darwin.
