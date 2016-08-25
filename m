From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: armv5tel-linux bootstrap tarball SIGILLs
Date: Thu, 25 Aug 2016 13:23:41 +0000
Message-ID: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

61faa4415ebd4f8b4f8c42728d7939a5162f7702 replaced the armv5tel-linux bootstrap tarball with a broken one.
### Steps to reproduce

On an armv5tel-linux host, `nixos-rebuild build` yields:

```
/nix/store/994cj0fsssrdsh7ywvhy48jk8xg88igv-perl-WWW-Curl-4.17.drv
/nix/store/g6jj67a5hgxbg71n09mxmrkc88239kh0-perl-DBI-1.636.drv
/nix/store/bg54m94mf2yjgsv19a01x3lnlbs0s1zg-perl-DBD-SQLite-1.48.drv
/nix/store/c613vkz5mxnbspkv65hdnd0mqcdlimd3-libsodium-1.0.10.drv
/nix/store/y1n4kvfwm6swjwlpzjg4v6i44f0chfjv-boehm-gc-7.2f.drv
/nix/store/3xgz5px42w40d03h5r46x1v2nwnp8d24-nix-1.11.2.drv
...
building path(s) ‘/nix/store/9k1nq10mlpxid4s31zgzx79hpicdx77k-bootstrap-tools’
builder for ‘/nix/store/n62xbf683fjfszpzn9sz8cvv89whi8d9-bootstrap-tools.drv’ failed due to signal 11 (Segmentation fault)
cannot build derivation ‘/nix/store/7b8fyd7zr1w9jqd3kw94m5wr7pxzncnc-bash-4.3-p42.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vq3p75bjjj6j4wi9fdfriqxhmwqrwwm2-bzip2-1.0.6.0.1.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17988
