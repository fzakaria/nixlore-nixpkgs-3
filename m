From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] A couple of vulkan utilities
Date: Sat, 02 Apr 2016 19:47:19 +0000
Message-ID: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] ~~OS X~~ (Not applicable)
  - [x] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`). See below
###### Notes

I don't think that this is quite ready to be merged as it's not easy to use the resultant binary or library.

In order to run `vulkaninfo` on Ubuntu it's necessary to do this at the moment: `LD_LIBRARY_PATH=/usr/lib/nvidia-355/:/usr/lib/x86_64-linux-gnu ~/.nix-profile/bin/vulkaninfo` 

I think that adding `/usr/lib/nvidia-355/` to `LD_LIBRARY_PATH` is unavoidable on Ubuntu due to #9415. Having to add `/usr/lib/x86_64-linux-gnu` is totally gross, and I'd rather avoid it if possible. This seems to be necessary to link with `libX11.so` and `libxcb-dri3.so`. Perhaps there should be some fancy library path patching in the mix.

I'd be grateful if someone on NixOS with a suitable driver installed could give `nix-shell -p vulkan-loader --command vulkaninfo` a spin and let me know what happens.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14404
base-commit: dabcd7d4c8163b773328a1e4867563ebfa85d2c4
