From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.salmon and dependencies
Date: Mon, 27 Nov 2017 08:25:15 +0000
Message-ID: <32097.rc153129540@nixpkgs.nixlore.dev>
In-Reply-To: <32097.patch.f74f5ed30cdd@nixpkgs.nixlore.dev>
References: <32097@nixpkgs.nixlore.dev> <32097.patch.f74f5ed30cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32097#discussion_r153129540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -304,6 +308,8 @@ in {
>  
>    rhpl = if !isPy3k then callPackage ../development/python-modules/rhpl {} else throw "rhpl not supported for interpreter ${python.executable}";
>  
> +  salmon = callPackage ../development/python-modules/salmon { };

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
