From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not able to start X, unknown host?
Date: Sun, 16 Jul 2017 14:39:31 +0000
Message-ID: <27425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27425
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`startx` produces an error of: 
```
hostname: Unknown host
xauth: file /home/demo/.serverauth.2821 does not exist
```

### Steps to reproduce
Using the minimal virtualbox image. 
```
services.xserver.enable = true;
services.xserver.desktopManager.xfce.enable = true;
services.xserver.videoDrivers = mkOverride 40 [ "virtualbox" , "vmware", "cirrus", "vesa", "modesetting"]
```

nix-env -i xinit
sudo nixos-rebuild-switch

## Technical details

nixos-version: 16.09.773.b8ede35
nix-env --version: nix-env (Nix) 1.11.4
build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27425
