From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Fri, 15 Jan 2016 23:04:10 +0000
Message-ID: <3986.c172121748@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-172121748
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LiliDeng

Sorry for the delay. Packaging azure-cli took some effort.

You can get a shell with azure-cli by running `nix-shell -p azure-cli`.
You need a very fresh nixpkgs checkout for this.

Also, I have pushed a temporary branch with the qemu patches reverts and other workarounds: https://github.com/Phreedom/nixpkgs/commits/revert-qemu

This is how you could build the image(tested on a nixos machine):
``` bash
cd $TEMP
git clone https://github.com/Phreedom/nixpkgs.git
cd nixpkgs
#checkout the workaround branch
git checkout revert-qemu

#build the image
NIXOS_CONFIG=$TEMP/nixpkgs/nixos/modules/virtualisation/azure-image.nix  NIX_PATH=$TEMP nix-build '<nixpkgs/nixos>' -A config.system.build.azureImage --argstr system x86_64-linux -o azure --option extra-binary-caches https://hydra.nixos.org -j 4
# the image hopefully ends up in $TEMP/nixpkgs/azure//disk.vhd

# get azure-cli running
NIX_PATH=$TEMP nix-shell -p azure-cli
# azure-cli becomes available in this shell only
azure login
```
An image built using this branch is available at https://nixos.blob.core.windows.net/images/nixos-unstable-standalone.vhd
