From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS build-vm does not know virtualisation.diskSize
Date: Sun, 14 Aug 2016 14:14:16 +0000
Message-ID: <16076.c239675765@nixpkgs.nixlore.dev>
In-Reply-To: <16076@nixpkgs.nixlore.dev>
References: <16076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16076#issuecomment-239675765
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the expected behavior? What has changed from one month ago where everything went fine without imports?

No this is not the expected behaviour.

This is indeed weird, as `qemu-vm.nix` is the only module to define `diskSize` and `writableStore` options.  Also, this module is supposed to be included by default in `vmConfig` of `nixos/default.nix`.

@layus Are you able to bisect the config `/home/layus/projects/nix_config/inginious-server.nix`, and isolate the minimal set which cause the same error?  And then bisect nixpkgs to find which commit cause this change?
