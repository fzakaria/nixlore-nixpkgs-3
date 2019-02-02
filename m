From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 5.2.4 -> 5.3.1, bump llvm version used from 3.8 to 7
Date: Sat, 02 Feb 2019 12:41:54 +0000
Message-ID: <55015.rc253264614@nixpkgs.nixlore.dev>
In-Reply-To: <55015.rc253260503@nixpkgs.nixlore.dev>
References: <55015@nixpkgs.nixlore.dev> <55015.rc253260503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55015#discussion_r253264614
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17857,7 +17857,7 @@ in
>    kdevelop-pg-qt = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop-pg-qt.nix {};
>  
>    kdevelop = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop.nix {
> -    llvmPackages = llvmPackages_38;
> +    llvmPackages = llvmPackages_7;

The llvm package provides the c++ parsing and analysis for kdevelop and different versions of llvm can dramatically impact how the application behaves. The decision to move from one version of llvm to another might not break compilation, but it could break functionality, so a person should specifically test any llvm bumps to avoid breaking behavior in the application.
