From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc closure size inflated due to saving `./configure` output
Date: Sat, 27 Oct 2018 17:04:03 +0000
Message-ID: <49287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49287
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[clever@system76:~/nixpkgs]$ strings result/lib/libvlccore.so | grep cy68nbgc684n858d0h407hmscmpy85jc --color
./configure  '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/7yn04lajw5kr6smbrnykh4mdfm0b.....
```
the bulk of its deps are now runtime deps, because its saving things like `PKG_CONFIG_PATH` in the binary

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49287
