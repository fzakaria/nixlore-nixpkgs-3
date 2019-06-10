From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uvloop isn't using system libuv
Date: Mon, 10 Jun 2019 20:56:54 +0000
Message-ID: <62970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62970
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

uvloop should have a way to build with the system libuv. However, currently, it is trying to build libuv itself each time.

See https://github.com/MagicStack/uvloop/blob/master/setup.py#L72

https://hydra.nixos.org/build/94429522

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62970
