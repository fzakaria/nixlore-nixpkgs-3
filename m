From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring module not unlocking login keyring on Plasma
Date: Mon, 23 May 2022 15:00:31 +0000
Message-ID: <86884.c1134787613@nixpkgs.nixlore.dev>
In-Reply-To: <86884@nixpkgs.nixlore.dev>
References: <86884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86884#issuecomment-1134787613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not fixed. As mentioned on [Discourse](https://discourse.nixos.org/t/unlocking-gnome-keyring-automatically-upon-login-with-kde-sddm/6966/3?u=jtojnar), gnome-keyring hooks into the login pam module:

https://github.com/NixOS/nixpkgs/blob/c11d9597c1b3cdc4fb44cbab48deec2cfbaa5281/nixos/modules/services/desktops/gnome/gnome-keyring.nix#L52

But unlike [lightdm](https://github.com/NixOS/nixpkgs/blob/51ba3f1ac9b5225112ceadf3473af0a2ba63ffea/nixos/modules/services/x11/display-managers/lightdm.nix#L275) and [GDM](https://github.com/NixOS/nixpkgs/blob/51ba3f1ac9b5225112ceadf3473af0a2ba63ffea/nixos/modules/services/x11/display-managers/gdm.nix#L314), [SDDM](https://github.com/NixOS/nixpkgs/blob/51ba3f1ac9b5225112ceadf3473af0a2ba63ffea/nixos/modules/services/x11/display-managers/sddm.nix#L218-L221) does not seem to include the `login` PAM module. It would need something like https://github.com/NixOS/nixpkgs/commit/5b9895b1a077c5c431b08a88749a4958472cab3c.
