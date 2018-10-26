From: "abrenk" <abrenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: add udev rules for Ledger Nano S
Date: Fri, 26 Oct 2018 09:44:37 +0000
Message-ID: <49106.c433351756@nixpkgs.nixlore.dev>
In-Reply-To: <49106@nixpkgs.nixlore.dev>
References: <49106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49106#issuecomment-433351756
X-GitHub-Login: abrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are already options for similar devices:
- `hardware.onlykey.enable` (defunct at the moment, uses 'builtin' instead of 'builtins' and requires a non-existing plugdev group, I have a pull request to fix this in progress)
- `hardware.nitrokey.enable` (plus `hardware.nitrokey.group`, which is not needed if the udev rule uses the uaccess tag to add an ACL entry for the current console user)
- `services.trezord.enable` (has similar udev rules, but also adds a systemd unit for a custom daemon)

The YubiKey (or any other security token) also needs udev rules to allow the console user to access the corresponding hidraw device, which is why systemd/udev introduced the ENV{ID_SECURITY_TOKEN} variable in `lib/udev/rules.d/70-uaccess.rules` to declaratively add the uaccess tag.

Using `services.udev.extraRules` in `configuration.nix` is not possible, because those rules end up in `99-local.rules` after the `70-uaccess.rules` that enable ENV{ID_SECURITY_TOKEN} and the uaccess tag.

Maybe a single option to enable support for all known security tokens would be the best solution.
