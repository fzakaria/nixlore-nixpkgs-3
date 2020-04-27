From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycoin: init at 0.90.20200322
Date: Mon, 27 Apr 2020 15:06:27 +0000
Message-ID: <85994.rc415893701@nixpkgs.nixlore.dev>
In-Reply-To: <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
References: <85994@nixpkgs.nixlore.dev> <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85994#discussion_r415893701
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1115,6 +1115,8 @@ in {
>      inherit (pkgs) pkgconfig;
>    });
>  
> +  pycoin = callPackage ../development/python-modules/pycoin { };

This probably shouldn't be so high up in the order. I would expect this would go farther down, in the line number >2000 range. I think this range is loosely reserved for important/high-demand packages.
