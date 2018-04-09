From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 09 Apr 2018 16:42:26 +0000
Message-ID: <38653.rc180157636@nixpkgs.nixlore.dev>
In-Reply-To: <38653.patch.c859867e4222@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev> <38653.patch.c859867e4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#discussion_r180157636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -317,6 +317,14 @@ in {
>  
>    pycryptodome = callPackage ../development/python-modules/pycryptodome { };
>  
> +  pycryptodome_3_3 = self.pycryptodome.overridePythonAttrs (oldAttrs: rec {

There is a policy of having only a single version of each package in `pythonPackages`
