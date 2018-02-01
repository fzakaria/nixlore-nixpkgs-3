From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Thu, 01 Feb 2018 08:45:31 +0000
Message-ID: <34473.rc165288635@nixpkgs.nixlore.dev>
In-Reply-To: <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev> <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#discussion_r165288635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2012,6 +2012,83 @@ in {
>      doCheck = false;
>    });
>  
> +  can = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
