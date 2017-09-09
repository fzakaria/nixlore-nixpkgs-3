From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: init at 0.5.0
Date: Sat, 09 Sep 2017 08:12:37 +0000
Message-ID: <29089.rc137921485@nixpkgs.nixlore.dev>
In-Reply-To: <29089.patch.c3f6b53bb6dd@nixpkgs.nixlore.dev>
References: <29089@nixpkgs.nixlore.dev> <29089.patch.c3f6b53bb6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29089#discussion_r137921485
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19114,6 +19114,8 @@ with pkgs;
>  
>    vault = callPackage ../tools/security/vault { };
>  
> +  vaultenv = callPackage ../tools/security/vaultenv { };

Haskell packages need to be registered in `pkgs/development/haskell-modules/configuration-common.nix` instead. Look for `tinc` in that file for an example of how this is done. You'll find it's actually easier than the construct you've used now.
