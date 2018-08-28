From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Tue, 28 Aug 2018 11:00:49 +0000
Message-ID: <45352.rc213268840@nixpkgs.nixlore.dev>
In-Reply-To: <45352.rc212399419@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev> <45352.rc212399419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#discussion_r213268840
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

Cocoa/x11 support is probably mutual exclusive - cocoa is preferred as it is the native environment. Building gtk3 without x11 support on linux does not make sense.
