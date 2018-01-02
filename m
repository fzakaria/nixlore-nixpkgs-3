From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Do not force numpy support from 1.65
Date: Tue, 02 Jan 2018 23:26:01 +0000
Message-ID: <33359.rc159338145@nixpkgs.nixlore.dev>
In-Reply-To: <33359.patch.00b038a3f829@nixpkgs.nixlore.dev>
References: <33359@nixpkgs.nixlore.dev> <33359.patch.00b038a3f829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33359#discussion_r159338145
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.66.nix b/pkgs/development/libraries/boost/1.66.nix
> @@ -9,6 +9,4 @@ callPackage ./generic.nix (args // rec {
>      sha256 = "5721818253e6a0989583192f96782c4a98eb6204965316df9f5ad75819225ca9";
>    };
>  
> -  enableNumpy = args.enableNumpy or true;

diito

(`enableNumpy = args.enableNumpy or `stdenv.hostPlatform == stdenv.buildPlatform;`)
