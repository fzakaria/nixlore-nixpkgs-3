From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Thu, 05 Feb 2015 11:06:04 +0000
Message-ID: <6132.c73029519@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-73029519
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well if you don't have a keyboard you need to make it work as soon as possible, it seems that the ISO doesn't pick up the `sony_laptop` kernel module in time, or at all, which makes it incompatible with your hardware. So the answer is just "Yes". Another alternative might be to not compile it into the kernel but just add it to `boot.kernelModules = [ "sony_laptop" ]` and `boot.initrd.kernelModules = [ "sony_laptop" ]` in your `configuration.nix`. Also I don't own or buy Sony products and the CONFIG_SONY_LAPTOP is just a guess from my part, you need to verify what kernel modules you need. If you are on ubuntu you should be able to use `lspci -v | grep Kernel` to see what kernel modules you need in order to yield a working system, disregarding any firmware blobs.

Irregardless, you "should" be able to build the ISO using `export NIXOS_CONFIG="/path/to/my/configuration.nix"` and it should work fine using it both for the ISO and your final `/etc/nixos/configuration.nix`
