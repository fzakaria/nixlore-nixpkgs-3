From: "vquintin" <vquintin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee with legacy nvidia driver
Date: Sat, 07 Oct 2017 10:54:39 +0000
Message-ID: <30185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30185
X-GitHub-Login: vquintin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is the first issue I fill on github, I hope I do it properly.
When I install bumblebee on my Intel/Nvidia laptop, it installs the latest nvidia driver when it should use "nvidiaLegacy340". I have no way of specifying the version of nvidia drivers to use in bumblebee.

One possible fix would be to add values in the enum "hardware.bumblebee.driver" to allow specifying the driver version and adapt the code accordingly.
Maybe [this line](https://github.com/NixOS/nixpkgs/blob/e582efb284d04879eb48504090d8c957c1e7dca8/nixos/modules/hardware/video/bumblebee.nix#L80) should be modified to pass the driver version

## Technical details
* System: `17.09.1502.19879836d1 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `17.09.1502.19879836d1`
* Sandboxing enabled: `build-use-sandbox = false`
* Relevant configuration:
```
  services.xserver.videoDrivers = [ "intel" ];
  hardware.bumblebee.enable = true;
  hardware.bumblebee.driver = "nvidia";
  nixpkgs.config.allowUnfree = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30185
