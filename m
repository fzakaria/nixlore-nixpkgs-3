From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Sat, 03 Feb 2018 07:51:59 +0000
Message-ID: <30307.rc165808210@nixpkgs.nixlore.dev>
In-Reply-To: <30307.patch.f001937efa51@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev> <30307.patch.f001937efa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#discussion_r165808210
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20710,6 +20710,36 @@ in {
>  
>    transaction = callPackage ../development/python-modules/transaction { };
>  
> +  translate-toolkit = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
