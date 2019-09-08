From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Sun, 08 Sep 2019 19:24:22 +0000
Message-ID: <68231.rc322025114@nixpkgs.nixlore.dev>
In-Reply-To: <68231.rc322023396@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev> <68231.rc322023396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#discussion_r322025114
X-GitHub-Login: ghost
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

We only want to pull from python3 packages in this case.
