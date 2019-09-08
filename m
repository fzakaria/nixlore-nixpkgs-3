From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Sun, 08 Sep 2019 18:42:48 +0000
Message-ID: <68231.rc322023396@nixpkgs.nixlore.dev>
In-Reply-To: <68231@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#discussion_r322023396
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21610,7 +21610,7 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> -  zeronet = callPackage ../applications/networking/p2p/zeronet { };
> +  zeronet = python3Packages.callPackage ../applications/networking/p2p/zeronet { };

Shouldn't it be simply `callPackage` since this is a python application? (nixpkgs manual section 9.14.2.2.2)
