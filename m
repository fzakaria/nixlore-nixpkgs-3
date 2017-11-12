From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto fonts and tools: update to newer tagged releases
Date: Sun, 12 Nov 2017 07:26:59 +0000
Message-ID: <31543.rc150402388@nixpkgs.nixlore.dev>
In-Reply-To: <31543.patch.0753e7c2f48c@nixpkgs.nixlore.dev>
References: <31543@nixpkgs.nixlore.dev> <31543.patch.0753e7c2f48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31543#discussion_r150402388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10985,14 +10985,14 @@ in {
>    };
>  
>    nototools = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
