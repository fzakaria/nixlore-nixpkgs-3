From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: stdenv-linux/setup: line 1305: jq: command not found
Date: Fri, 04 Jan 2019 15:11:31 +0000
Message-ID: <53405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53405
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am playing around with the `dockerTools` and when trying to building the image I get the following error:

```
# more output not included above...
Unpacking base image...
From-image name wasn't set. Read docker.io/nixos/nix.
From-image tag wasn't set. Read latest.
/nix/store/j6k3spjs9rfd334za09ndk6zpbmaailq-stdenv-linux/setup: line 1305: jq: command not found
[    2.294509] reboot: Power down
builder for '/nix/store/ifr0wlrs7fwzckbxy13dwibd6g7wm0zg-docker-layer-test.drv' failed with exit code 127
cannot build derivation '/nix/store/2msxbarm2yxcpmjjrv86k9519yp7vd5k-docker-image-test.tar.gz.drv': 1 dependencies couldn't be built                                                                               
error: build of '/nix/store/2msxbarm2yxcpmjjrv86k9519yp7vd5k-docker-image-test.tar.gz.drv' failed
```

However looking into `/nix/store/j6k3spjs9rfd334za09ndk6zpbmaailq-stdenv-linux/setup:1305` there is no `jq` mentioned there and neither is it anywhere in that file.

### Steps to reproduce

I created a minimal example here: https://gist.github.com/markus1189/f006d58e494cce4c3ba570e64ec0baef 
Executing `nix-build` on that triggers the error for me, full output here: https://gist.github.com/markus1189/f006d58e494cce4c3ba570e64ec0baef#file-output-txt


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.9, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53405
