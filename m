From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jupyterhub - the sequel
Date: Thu, 23 Nov 2017 02:30:51 +0000
Message-ID: <31950.rc152715732@nixpkgs.nixlore.dev>
In-Reply-To: <31950.patch.3662bd4f547d@nixpkgs.nixlore.dev>
References: <31950@nixpkgs.nixlore.dev> <31950.patch.3662bd4f547d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31950#discussion_r152715732
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10042,6 +10048,8 @@ in {
>  
>    jupyter_core = callPackage ../development/python-modules/jupyter_core { };
>  
> +  jupyterhub = callPackage ../development/python-modules/jupyterhub { };

I don't think this should be in pythonPackages (or python-modules). Since it provides a binary to run, I think this should be a separate application in top-level
