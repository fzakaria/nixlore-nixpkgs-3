From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Tue, 31 Oct 2017 12:23:50 +0000
Message-ID: <30889.c340746210@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-340746210
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed you were overriding `qemu_test`, hoped that explained the difference, but building it with `gtkSupport = true;` seems to work here.

Ok so I can confirm `nixos-rebuild build-vm` with the snippet you gave (put in configuration.nix) does not work--configure doesn't seem to find "gtk". This is on 17.09.

Something about master vs 17.09 is the key, apparently? For example, this gives GTK-capable QEMU goodness:

```
nixos-rebuild build-vm -I nixpkgs=https://github.com/dtzWill/nixpkgs/archive/experimental/qemu-gtk.tar.gz
```
