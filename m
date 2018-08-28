From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Tue, 28 Aug 2018 18:56:47 +0000
Message-ID: <45352.rc213433781@nixpkgs.nixlore.dev>
In-Reply-To: <45352.rc212399419@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev> <45352.rc212399419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#discussion_r213433781
X-GitHub-Login: LnL7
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

Exactly, I'm not sure if this broke because of the refactor or a recent update but gui support was disabled or actually didn't work before. I couldn't get Cocoa to work and while gvim with X11 isn't very nice/useful on darwin it does enable +clientserver support.
