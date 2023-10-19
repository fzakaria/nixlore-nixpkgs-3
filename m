From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test full disk encryption with both luks formats
Date: Thu, 19 Oct 2023 08:30:55 +0000
Message-ID: <85154.c1770321491@nixpkgs.nixlore.dev>
In-Reply-To: <85154@nixpkgs.nixlore.dev>
References: <85154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85154#issuecomment-1770321491
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be waiting for entropy?

I'm not sure. The VM has a `virtio-rng-pci` and I've checked the available entropy on host via `/proc/sys/kernel/random/entropy_avail` and grafana and it is constant at 256.

I've tried running this interactively, connecting to VNC and mashing keys but it doesn't seem to help.

If anyone wants to try, you can compare these two
```
NIX_PATH=nixpkgs=../.. nix-build installer.nix -A fullDiskEncryption
NIX_PATH=nixpkgs=../.. nix-build installer.nix -A fullDiskEncryptionFormat2
```
