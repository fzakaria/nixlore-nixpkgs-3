From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Wed, 06 Mar 2019 18:29:51 +0000
Message-ID: <56551.rc263074342@nixpkgs.nixlore.dev>
In-Reply-To: <56551.patch.1b53ef09a4af@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.patch.1b53ef09a4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r263074342
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5616,6 +5616,8 @@ with pkgs;
>  
>    tpm-luks = callPackage ../tools/security/tpm-luks { };
>  
> +  trezorCipherKeyValue = callPackage ../tools/misc/trezorCipherKeyValue { };

these shouldn't be camelCased, see the nixpkgs manual¹²

> Names of files and directories should be in lowercase, with dashes between words — not in camel case. For instance, it should be all-packages.nix, not allPackages.nix or AllPackages.nix.

¹https://nixos.org/nixpkgs/manual/#sec-package-naming
²https://nixos.org/nixpkgs/manual/#sec-organisation
