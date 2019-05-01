From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonocc-core: init at 0.18.1
Date: Wed, 01 May 2019 14:24:02 +0000
Message-ID: <60643.rc280086805@nixpkgs.nixlore.dev>
In-Reply-To: <60643.patch.5a3652520d80@nixpkgs.nixlore.dev>
References: <60643@nixpkgs.nixlore.dev> <60643.patch.5a3652520d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60643#discussion_r280086805
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -782,6 +782,8 @@ in {
>  
>    python-mnist = callPackage ../development/python-modules/python-mnist { };
>  
> +  pythonocc-core = callPackage ../development/python-modules/pythonocc-core { };

`toPythonModule` needs to be used here so it can be used in `python.buildEnv`.
