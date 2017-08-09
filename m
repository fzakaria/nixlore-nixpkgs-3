From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog: init at v0.13.7
Date: Wed, 09 Aug 2017 06:54:38 +0000
Message-ID: <28036.rc132102905@nixpkgs.nixlore.dev>
In-Reply-To: <28036.rc132027621@nixpkgs.nixlore.dev>
References: <28036@nixpkgs.nixlore.dev> <28036.rc132027621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28036#discussion_r132102905
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8432,6 +8432,8 @@ with pkgs;
>    };
>    libkrb5 = krb5Full.override { type = "lib"; };
>  
> +  languageMachines = import ../development/libraries/languagemachines/packages.nix { inherit callPackage; };

That's a very good point! I will make frog available at the top level. I don't think its dependencies are used a lot outside frog, so I think it doesn't make sense to put everything in the already big `all-packages.nix`.

Is there a way to also include my test without polluting `all-packages.nix`? (It's a simple `runCommand` derivation that makes sure frog works as expected without a mutable `frog.out`, lingering builder state, etc.)
