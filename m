From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Sat, 18 Aug 2018 19:43:57 +0000
Message-ID: <44630.rc211084430@nixpkgs.nixlore.dev>
In-Reply-To: <44630.rc208326371@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev> <44630.rc208326371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#discussion_r211084430
X-GitHub-Login: LnL7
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

Well vim fails without x11 and this hurts discoverability, I only knew about this because nix-locate found a header in gtk2-x11. But I removed it for now.
