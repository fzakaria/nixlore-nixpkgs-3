From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install NixOS with systemd-boot
Date: Wed, 29 Aug 2018 00:22:33 +0000
Message-ID: <45032.c416782446@nixpkgs.nixlore.dev>
In-Reply-To: <45032@nixpkgs.nixlore.dev>
References: <45032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45032#issuecomment-416782446
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad you got it working by using Grub. It's interesting systemd-boot didn't work for you.

Note, you forgot to enable the swap LV prior to running `nixos-generate-config`, which is why `swapDevices = [ ]` is an empty list in your `hardware-configuration.nix`. It's an easy fix, just boot the system, use `swapon` to enable your swap LV, run `nixos-generate-config` again, and finally `nixos-rebuild switch`.
