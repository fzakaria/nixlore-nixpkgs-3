From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Sat, 03 Feb 2018 08:09:13 +0000
Message-ID: <34296.rc165808483@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r165808483
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5295,6 +5295,25 @@ in {
>      };
>    };
>  
> +  isso = buildPythonPackage rec {

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
