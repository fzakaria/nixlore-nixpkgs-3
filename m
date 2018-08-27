From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonefl: 1.20.0 -> 1.21.0
Date: Mon, 27 Aug 2018 10:11:52 +0000
Message-ID: <45668.rc212928692@nixpkgs.nixlore.dev>
In-Reply-To: <45668.patch.4f82d135f7e5@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev> <45668.patch.4f82d135f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668#discussion_r212928692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15649,10 +15649,10 @@ EOF
>    # Should be bumped along with EFL!
>    pythonefl = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
