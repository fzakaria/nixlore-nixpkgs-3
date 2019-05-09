From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update system with nixos-rebuild due to 443 from codeload.github.com
Date: Thu, 09 May 2019 13:21:27 +0000
Message-ID: <61188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61188
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Something changed between my current `nix-channel` generation (`nixos-19.03.172463.6e29f22551d`) and the latest version, whenever I update my channels and try to rebuild I get 

```text
100   165    0   165    0     0    323      0 --:--:-- --:--:-- --:--:--   322
curl: (7) Failed to connect to codeload.github.com port 443: Connection refused
error: cannot download source from any mirror
builder for '/nix/store/4fc8m653bapwm496vfdhh5z2jb0sqi1d-source.drv' failed with exit code 1
cannot build derivation '/nix/store/4g2v05b0hcb3ayw14cnlzvpnyinnwhip-emacs-company-quickhelp-20180525.303.drv': 1 dependencies couldn't be built
building '/nix/store/4gafajxzybavkwccj1axr17hydmyqp8q-source.drv'...
building '/nix/store/4m8x232jpddd7i5zmqpjpjsmj1qkbll7-source.drv'...
building '/nix/store/5awzsi2q1ailc51v64qcnzrqvz2kgywa-source.drv'...
building '/nix/store/5d3li98539v7jzn6p9a4ib35xblhlbzy-source.drv'...
cannot build derivation '/nix/store/0ffpjfq8nhhff8narc6qpsanscrg4z2h-emacs-with-packages-26.1.drv': 1 dependencies couldn't be built
```

It is always a Emacs package from GitHub where it fails, so I think it is because I'm getting rate limited by them. However because of this I cannot update my system, I use `home-manager` as a NixOS module and my Emacs configuration is bundled together with my system and updated alongside the rest of my system.

### Steps to reproduce
N/A (other than installing NixOS, cloning my dotfiles and install my `neptune` machine).


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.10, NixOS, 19.03.172392.6d7ed964296 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172463.6e29f22551d, unstable-19.09pre178260.190727db4ea"`
 - channels(sondre): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61188
