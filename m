From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pywatchman: 1.3.0 -> 1.4.1
Date: Wed, 29 Aug 2018 07:59:39 +0000
Message-ID: <45732.rc213579753@nixpkgs.nixlore.dev>
In-Reply-To: <45732.patch.58db095c86d3@nixpkgs.nixlore.dev>
References: <45732@nixpkgs.nixlore.dev> <45732.patch.58db095c86d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45732#discussion_r213579753
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4431,17 +4431,15 @@ in {
>  
>    pywatchman = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
