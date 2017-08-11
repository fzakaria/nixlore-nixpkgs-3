From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog: init at v0.13.7
Date: Fri, 11 Aug 2017 22:59:50 +0000
Message-ID: <28036.rc132798446@nixpkgs.nixlore.dev>
In-Reply-To: <28036.rc132027621@nixpkgs.nixlore.dev>
References: <28036@nixpkgs.nixlore.dev> <28036.rc132027621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28036#discussion_r132798446
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8432,6 +8432,8 @@ with pkgs;
>    };
>    libkrb5 = krb5Full.override { type = "lib"; };
>  
> +  languageMachines = import ../development/libraries/languagemachines/packages.nix { inherit callPackage; };

You can add it to `checkPhase`, so it will be run when the package is build.
