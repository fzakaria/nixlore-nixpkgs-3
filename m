From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin attribute cleanup
Date: Wed, 30 Aug 2017 21:37:29 +0000
Message-ID: <28767.rc136196521@nixpkgs.nixlore.dev>
In-Reply-To: <28767.patch.c4f18901b425@nixpkgs.nixlore.dev>
References: <28767@nixpkgs.nixlore.dev> <28767.patch.c4f18901b425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28767#discussion_r136196521
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11837,53 +11837,8 @@ with pkgs;
> [...]
> -    stubs = callPackages ../os-specific/darwin/stubs {};
> -
> -    usr-include = callPackage ../os-specific/darwin/usr-include {};
> -
> -    DarwinTools = callPackage ../os-specific/darwin/DarwinTools {};
> -  });
> +  # Darwin package set
> +  darwin = callPackage ./darwin-packages.nix { };

There's a `callPackages` (note the "s") that might be more appropriate here.
