From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx with nginxModules.echo is broken on nixos-17.09
Date: Tue, 19 Sep 2017 05:48:15 +0000
Message-ID: <29555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29555
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As per the title, `nginx` with `nginxModules.echo` is broken on revision `670b4e29adc16e0a29aa5b4c126703dcca56aeb6`

### Steps to reproduce
```
git clone https://github.com/NixOS/nixpkgs-channels
cd nixpkgs-channels
git checkout 670b4e29adc16e0a29aa5b4c126703dcca56aeb6
nix-build -I nixpkgs=. -E "with import <nixpkgs> {}; let stable = import <nixpkgs/pkgs/servers/http/nginx/stable.nix>; in pkgs.callPackage stable { modules = [nginxModules.echo]; }"
```
## Technical details

* System: 17.03.1820.a0e6a891ee
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: `670b4e29adc16e0a29aa5b4c126703dcca56aeb6`
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29555
