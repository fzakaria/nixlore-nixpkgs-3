From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Thu, 26 Mar 2020 02:06:14 +0000
Message-ID: <78827.c604185768@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#issuecomment-604185768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this is right, but:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-78827-1]$ nix-build -E "(import ./nixpkgs/nixos/lib/eval-config.nix { modules = [ ./nixpkgs/nixos/modules/virtualisation/azure-image.nix ({...}: { config.virtualisation.azureImage.diskSize = 4096; }) ]; }).config.system.build.azureImage"
...
WARNING: Image format was not specified for 'nixos.raw' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
qemu-system-x86_64: CPU model 'host' requires KVM
builder for '/nix/store/4xd7jnanlllr2jl0bmsxga3nmwck23qs-azure-image.drv' failed with exit code 1
error: build of '/nix/store/4xd7jnanlllr2jl0bmsxga3nmwck23qs-azure-image.drv' failed
```
