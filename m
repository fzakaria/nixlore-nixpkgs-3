From: "lbonn" <lbonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-bootloader" fails
Date: Tue, 27 Dec 2016 23:28:49 +0000
Message-ID: <18783.c269397665@nixpkgs.nixlore.dev>
In-Reply-To: <18783@nixpkgs.nixlore.dev>
References: <18783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18783#issuecomment-269397665
X-GitHub-Login: lbonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to fail on this line:

https://github.com/NixOS/nixpkgs/blob/c311871a6d0a3f83a0cec3e6b8804a741b83dcb5/nixos/modules/virtualisation/qemu-vm.nix#L147

I traced it with trial and error by inserting some `return 0`. If someone knows a better way to debug `runInLinuxVM` invocations, I'd be glad to know about it.
