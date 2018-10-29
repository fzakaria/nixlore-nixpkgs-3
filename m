From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 29 Oct 2018 16:09:21 +0000
Message-ID: <49403.c433971250@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-433971250
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the possibility to log in to testing machines interactively `nix-build some-test.nix -A driver` and then running `result/bin/nixos-test-driver` or `result/bin/nixos-run-vms`, which I think is a crucial feature for developing and debugging nixos tests. 

It also breaks `nixos-build-vms` which uses `qemu_test` by default because the resulting VMs are headless and non-interactive.
