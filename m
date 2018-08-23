From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Thu, 23 Aug 2018 17:49:05 +0000
Message-ID: <45352.rc212399419@nixpkgs.nixlore.dev>
In-Reply-To: <45352.patch.cfc3d7c9181f@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev> <45352.patch.cfc3d7c9181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#discussion_r212399419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9682,6 +9682,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
>    };
>  
> +  gtk3-x11 = gtk3.override {
> +    x11Support = true;

Can you maybe add a comment that is for macOS where by default gtk3 uses Cocoa (?) instead of x11?
