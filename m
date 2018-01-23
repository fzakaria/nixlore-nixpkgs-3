From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc fails to build on release-17.09
Date: Tue, 23 Jan 2018 11:36:09 +0000
Message-ID: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`rustc` seems to be broken on the `17.09` channel. Apparently, the breakage was introduced with 0186286433cccbf6faf288c22df03e63e46dd94d as [Hydra suggests](https://hydra.nixos.org/eval/1427256?filter=rustc&compare=1427240&full=#tabs-now-fail).

Maybe we can use that as a starting point.


### Steps to reproduce
```
cd nixpkgs
git checkout channels/nixos-17.09
nix-build -A pkgs.rustc
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.git.5225428 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5788_e3013543`
 - channels(root): `"nixos-16.09.1512.6b28bd0"`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34189
