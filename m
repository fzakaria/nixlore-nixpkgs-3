From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost error when NIXOS_CONFIG is not an absolute path
Date: Fri, 19 Sep 2014 07:59:58 +0000
Message-ID: <4162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4162
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ NIXOS_CONFIG=nixos/modules/virtualisation/azure-image.nix nix-build '<nixpkgs/nixos>' -A config.system.build.azureImage
error: boost::too_many_args: format-string refered to less arguments than were passed

$ NIXOS_CONFIG=`pwd`/nixos/modules/virtualisation/azure-image.nix nix-build '<nixpkgs/nixos>' -A config.system.build.azureImage
/nix/store/wn0ixlh1xi7n24s11fvb6p197500xkmf-azure-image

nix-build '<nixpkgs/nixos>' -A config.system.build.azureImage -I nixos-config=nixos/modules/virtualisation/azure-image.nix
/nix/store/wn0ixlh1xi7n24s11fvb6p197500xkmf-azure-image
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4162
