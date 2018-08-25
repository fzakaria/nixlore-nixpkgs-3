From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Sat, 25 Aug 2018 11:14:06 +0000
Message-ID: <45352.rc212796080@nixpkgs.nixlore.dev>
In-Reply-To: <45352.rc212399419@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev> <45352.rc212399419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#discussion_r212796080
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

That sounds confusing. gtk3 uses cocoa by default which makes sense and `gtk3-x11` uses x11 everywhere. Using gtk3-x11 on linux doesn't change anything.
