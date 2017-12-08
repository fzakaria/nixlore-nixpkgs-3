From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rdflib: 4.1.2 -> 4.2.2
Date: Fri, 08 Dec 2017 16:28:41 +0000
Message-ID: <32455.rc155817764@nixpkgs.nixlore.dev>
In-Reply-To: <32455.patch.493c15816a78@nixpkgs.nixlore.dev>
References: <32455@nixpkgs.nixlore.dev> <32455.patch.493c15816a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32455#discussion_r155817764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17306,17 +17306,21 @@ in {
>  
>  
>    rdflib = buildPythonPackage (rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
