From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a way to pin a NixOS version within the module system.
Date: Tue, 18 Apr 2017 12:04:22 +0000
Message-ID: <11106.c294809224@nixpkgs.nixlore.dev>
In-Reply-To: <11106@nixpkgs.nixlore.dev>
References: <11106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11106#issuecomment-294809224
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra while in general the `scopedImport` mechanism can be similar, it's not quite the same:

1. `scopedImport` still ([as far as I can tell](https://github.com/NixOS/nix/issues/1212)) doesn't cache loaded .nix files, which can make it potentially quite a bit slower and less deterministic than regular import. Furthermore, implementing that memoization seems tricky.
2. If your entry point is just a configuration.nix, you don't control the actual entry point to evaluation (which is an implicit `evalConfig` wrapped up in `nixos-rebuild` somewhere), which leads to horrible hacks like my triple `###` syntax for manipulating `~/.nix-channels` in the EC2 (and soon other cloud providers) metadata processor. If we had something like this, we could kill the horrible `###` stuff in our metadata and stay in pure Nix, which would also bring a few other advantages. The other place this applies is declarative containers, where we also don't currently have a clear entry point around evaluation of the modules. Note that I care about this because I want to version my modules just like I version my packages, so the various mechanisms like `nixpkgs.overlays` don't achieve any of this.

I don't know if this is the implementation we'll end up using, but do you agree that given the above this is at least something that's nice to have, even given the existence of `scopedImport`?

cc @grahamc given his interest in https://github.com/NixOS/nixops/issues/649
