From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.buildImage` fails
Date: Thu, 21 Sep 2017 09:37:49 +0000
Message-ID: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`dockerTools.buildImage` fails. Thanks @nlewo for helping to find the right example to reproduce the problem!

### Steps to reproduce
```
nix-build \
 -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/a75265924f5f3ee73fdd30c9713b2f8177b7fb98.tar.gz \
-E 'with import <nixpkgs> {}; pkgs.dockerTools.buildImage { fromImage = pkgs.dockerTools.pullImage { imageName = "alpine"; imageTag = "3.6"; sha256 = "120lvxx285f0xmrsq4v3p2ny6ln32nm35n78rz21p3ybqr454grg";}; name = "test"; }'
```
## Technical details

* System: 17.09beta853.06896f2648 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09beta853.06896f2648"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29636
