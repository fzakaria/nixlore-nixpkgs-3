From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Wed, 25 Sep 2019 17:53:09 +0000
Message-ID: <61718.c535136893@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-535136893
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had the same issue after switching to 19.09 and switching back to 19.03.

Timeline:

- `nix-channel --remove nixos`
- `nix-channel add https://nixos.org/channels/nixos-19.09 nixos`
- `nixos-rebuild switch`
- `reboot now`
- booted fine, but there was an unrelated problem, so decided to rollback
- `nixos-rebuild switch --rollback`
- `reboot now`
- got the `error: symbol 'grub_file_filters' not found"` error

I don't use EFI.

Solved it by reinstalling the bootloader with a usb stick.
