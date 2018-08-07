From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Tue, 07 Aug 2018 17:53:53 +0000
Message-ID: <44630.rc208326371@nixpkgs.nixlore.dev>
In-Reply-To: <44630.patch.2286655abd99@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev> <44630.patch.2286655abd99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#discussion_r208326371
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9628,15 +9628,20 @@ with pkgs;
> [...]
>    };
>  
> -  gtk3 = callPackage ../development/libraries/gtk+/3.x.nix { };
> +  gtk3 = callPackage ../development/libraries/gtk+/3.x.nix {
> +    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
> +  };
> +
> +  gtk3-x11 = gtk3.override {

Without a use case, I don't think we need to add this here. Packages depending on GTK shouldn't care what backend it has.
