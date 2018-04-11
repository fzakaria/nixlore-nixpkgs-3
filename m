From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS cannot build latest nodejs 9
Date: Wed, 11 Apr 2018 14:58:04 +0000
Message-ID: <38774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38774
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I keep seeing odd errors when running `nix-env -iA nixpkgs-latest.nodejs-9_x`:
```
patching sources
applying patch /nix/store/m2qc8a9c4yr5xmqck50fpzzwzpqggbbw-stacksize-detection.patch
patch: **** can't open file pcre_exec.c : Interrupted system call
builder for '/nix/store/yj5s2fkrvypmpxp27lq60y1ka8zf462m-pcre-8.41.drv' failed with exit code 2
cannot build derivation '/nix/store/fpxb0dbi1cfd1ynjax6w5liwn74qpfni-gnugrep-3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z959zjng2slnwf0nmb9iag6rfcif4jkg-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mnz49w3kjwwx9z27xw5lpzafqkppz430-bash-4.4-p19.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/86jmfbqg19ijjkhh09b3v2k2myxgwx6a-nodejs-9.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/86jmfbqg19ijjkhh09b3v2k2myxgwx6a-nodejs-9.11.1.drv' failed
```

### Steps to reproduce
1. add latest master as a channel
2. run `nix-env -iA nixpkgs-latest.nodejs-9_x`


## Technical details

```
system: "x86_64-darwin", multi-user?: yes, version: nix-env (Nix) 2.0, channels(root): "nixpkgs-18.03pre129212.098c7f3d945", channels(eli): "hotfix, nixpkgs-latest", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38774
