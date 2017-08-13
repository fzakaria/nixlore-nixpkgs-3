From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog: init at v0.13.7
Date: Sun, 13 Aug 2017 20:49:02 +0000
Message-ID: <28036.rc132852922@nixpkgs.nixlore.dev>
In-Reply-To: <28036.rc132027621@nixpkgs.nixlore.dev>
References: <28036@nixpkgs.nixlore.dev> <28036.rc132027621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28036#discussion_r132852922
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8432,6 +8432,8 @@ with pkgs;
>    };
>    libkrb5 = krb5Full.override { type = "lib"; };
>  
> +  languageMachines = import ../development/libraries/languagemachines/packages.nix { inherit callPackage; };

> As it is not part of the main namespace, the packages will be not build by hydra

Its possible to use `recurseIntoAttrs`
