From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: use latest qt
Date: Tue, 26 Nov 2019 20:46:16 +0000
Message-ID: <74289.rc350971774@nixpkgs.nixlore.dev>
In-Reply-To: <74289.patch.e569ef70f70c@nixpkgs.nixlore.dev>
References: <74289@nixpkgs.nixlore.dev> <74289.patch.e569ef70f70c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74289#discussion_r350971774
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21608,7 +21608,7 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> -  zoom-us = libsForQt59.callPackage ../applications/networking/instant-messengers/zoom-us { };
> +  zoom-us = libsForQt5.callPackage ../applications/networking/instant-messengers/zoom-us { };

I think this was done with 5.9 originally because that's what zoom bundles with. CHanging it to 5.12 could cause ABI incompatibilities.
