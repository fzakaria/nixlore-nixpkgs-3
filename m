From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No doublequotes around attribute name in NixOS module errors
Date: Mon, 19 Sep 2016 17:03:21 +0000
Message-ID: <18764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18764
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

(moved from https://github.com/NixOS/nix/issues/1065)

I've got this error when trying to configure nginx module.

```
building all machine configurations...
error: The option `services.nginx.virtualHosts.content.defenders.com./' defined in `/home/deployer/testing/fleet/test.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
```

I think, this warning should include double-quotes around `content.defenders.com` and `/`
### Steps to reproduce

Make some errorneous nginx config

```
    services.nginx.enable = true;
    services.nginx.virtualHosts."content.defenders.com"."/" = "/";
```
## Technical details
- Nixpkgs and nixos version: https://github.com/NixOS/nixpkgs/archive/c47eb4a43a9ab338c26b6b05d59ad0cb90507ed1.tar.gz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18764
