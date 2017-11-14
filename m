From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Tue, 14 Nov 2017 03:39:05 +0000
Message-ID: <31606.c344136929@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-344136929
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably kill the KVM dependency in `make-disk-image.nix` with a bit more effort. I think the OpenWRT project figured out how to convince grub to install to an image, and if necessary we could also submit a patch upstream. See [here](https://wiki.openwrt.org/doc/howto/vmware) and [here](https://dev.openwrt.org/browser/trunk/target/linux/x86/image/Makefile?rev=49407#L107).
