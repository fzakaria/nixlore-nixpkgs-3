From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_pinentry:_1.0.0_=E2=86=92_1.1.0?=
Date: Sat, 16 Dec 2017 03:15:57 +0000
Message-ID: <32733.rc157332751@nixpkgs.nixlore.dev>
In-Reply-To: <32733.rc157332702@nixpkgs.nixlore.dev>
References: <32733@nixpkgs.nixlore.dev> <32733.rc157332702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32733#discussion_r157332751
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -35,7 +35,7 @@ with lib;
>        networkmanager_pptp = pkgs.networkmanager_pptp.override { withGnome = false; };
>        networkmanager_vpnc = pkgs.networkmanager_vpnc.override { withGnome = false; };
>        networkmanager_iodine = pkgs.networkmanager_iodine.override { withGnome = false; };
> -      pinentry = pkgs.pinentry.override { gtk2 = null; qt4 = null; };
> +      pinentry = pkgs.pinentry.override { gtk2 = null; };

Won’t that be infinite recursion?

Edit: Indeed

```
while evaluating the attribute ‘pinentry_ncurses’ at /home/jtojnar/Projects/nixpkgs/pkgs/top-level/all-packages.nix:3982:3:
infinite recursion encountered, at /home/jtojnar/Projects/nixpkgs/pkgs/top-level/all-packages.nix:3982:22
```
