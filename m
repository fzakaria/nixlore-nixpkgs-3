From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: enable python command
Date: Thu, 03 May 2018 12:08:16 +0000
Message-ID: <39919.rc185775541@nixpkgs.nixlore.dev>
In-Reply-To: <39919.patch.b62788f74422@nixpkgs.nixlore.dev>
References: <39919@nixpkgs.nixlore.dev> <39919.patch.b62788f74422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39919#discussion_r185775541
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
> +  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" "-DUSE_PYTHON=true" ];

Can we turn this into a package option?
