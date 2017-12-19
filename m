From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.15.0 -> 1.18.0
Date: Tue, 19 Dec 2017 13:18:03 +0000
Message-ID: <32843.rc157750814@nixpkgs.nixlore.dev>
In-Reply-To: <32843.patch.b34c6356dad9@nixpkgs.nixlore.dev>
References: <32843@nixpkgs.nixlore.dev> <32843.patch.b34c6356dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32843#discussion_r157750814
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18377,11 +18377,11 @@ in {
>    };
>  
>    texttable = self.buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
