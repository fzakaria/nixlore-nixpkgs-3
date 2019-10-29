From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot: Add support for btrfs auto-resizing at boot
Date: Tue, 29 Oct 2019 00:50:56 +0000
Message-ID: <72143.c547208308@nixpkgs.nixlore.dev>
In-Reply-To: <72143@nixpkgs.nixlore.dev>
References: <72143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72143#issuecomment-547208308
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samvv Just throwing an idea here: have you tried rebuilding and testing in a VM? (e.g. `NIXOS_CONFIG="$(readlink -f test-cfg.nix)" nixos-rebuild build-vm && ./result/bin/run-*-vm -chardev stdio,mux=on,id=char0,signal=off -mon chardev=char0,mode=readline -serial chardev:char0 -snapshot`
