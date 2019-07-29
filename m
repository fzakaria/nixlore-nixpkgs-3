From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Mon, 29 Jul 2019 00:56:49 +0000
Message-ID: <64321.rc308028268@nixpkgs.nixlore.dev>
In-Reply-To: <64321.rc307995087@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.rc307995087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r308028268
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -346,6 +346,8 @@ in {
>  
>    clustershell = callPackage ../development/python-modules/clustershell { };
>  
> +  CNVkit = callPackage ../applications/science/biology/cnvkit { };

@jbedo My understanding is that everything in pkgs/top-level/python-packages.nix should belong to pkgs/development/python-modules. If we chose to ignore the module and keep `CNVkit` in pkgs/applications/ then it should be imported in pkgs/top-level/all-packages.nix
