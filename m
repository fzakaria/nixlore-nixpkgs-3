From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Sun, 23 Sep 2018 22:22:02 +0000
Message-ID: <34409.c423852372@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-423852372
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the easiest way to test this would be to do the following while you're in the working tree with this branch: `nixos-rebuild -I nixos-config=./test-vm.nix -I nixpkgs=$PWD build-vm-with-bootloader && ./result/bin/run-nixos-vm`. You'll find that without the commit in this PR the VM will not boot.
