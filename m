From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam won't install - cannot download libacl1.deb from any mirror
Date: Mon, 03 Dec 2018 22:02:31 +0000
Message-ID: <51476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51476
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to move to the 18.09 channel, and I'm finding that I can't install. The output ends with:

```
error: cannot download libacl1.deb from any mirror
builder for ‘/nix/store/7xycciij6r8ri5sb55i8msq1a9mcn5fv-libacl1.deb.drv’ failed with exit code 1
building path(s) ‘/nix/store/nz6s87npcf6l7yndnmkkkrjakp6rwvsf-libacl1.deb’
cannot build derivation ‘/nix/store/ml9gdq2s4lk855wmfsanyd7h34frrav1-steam-runtime.json.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dlh5sd2l1d48ly0g52p65j8p2cx40lyc-steam-runtime-2016-08-13.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p61s38r9n9m8ncyz82a14abn9c7c6d5k-steam-runtime-wrapped.drv’: 1 dependencies couldn't be built
killing process 5764
building path(s) ‘/nix/store/si6rc9vkmi9smclkfp32qc13g0j50gd5-libappindicator1.deb’
cannot build derivation ‘/nix/store/1kpk36d1g70kg3583mh4d9yqw2mvppx2-steam-usr-multi.drv’: 1 dependencies couldn't be built
killing process 5763
building path(s) ‘/nix/store/mi58snzic3v8as0vinvs9fd44hsgz5h2-steam-wrapper.sh’
building path(s) ‘/nix/store/rh3r33apc5ggnl0dlf0z5zazhkmydbs6-steam_1.0.0.51.tar.gz’
building path(s) ‘/nix/store/pbxnxg59q22kxqpxwcbgqiz8gn3nhg9d-lidEvent.sh’
cannot build derivation ‘/nix/store/nx2chzl1a1yx62nhylgrdgj3kzvbi7pj-steam-fhs.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/2asccccya8sqlwg7hj7aip328wlc27sr-unit-script-container_-post-start’
cannot build derivation ‘/nix/store/dy869jgrrzvr7yq85if9b6bik4rbf0fg-steam-init.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/3imzahm7xaany8xmnrvnd003qpd81jl2-mdadm.conf’
cannot build derivation ‘/nix/store/sfq496h58qbi0ichyzlagrzz89vkgy16-steam.drv’: 1 dependencies couldn't be built
killing process 5767
killing process 5765
building path(s) ‘/nix/store/v3849iwqmlijidamvaa7y5pdyvkmqx7p-unit-script-container_-pre-start’
building path(s) ‘/nix/store/gp1w98w8djb4c0xmb453r184sb46yn35-unit-script-container_-pre-stop’
building path(s) ‘/nix/store/bnxl0fzakzblann7a3liisgf0193qx92-unit-script-container_-start’
cannot build derivation ‘/nix/store/a380pv1wx5zl860ymnfh62jz6sy5l503-system-path.drv’: 1 dependencies couldn't be built
killing process 5766
killing process 2750
killing process 2749
killing process 5762
cannot build derivation ‘/nix/store/x3sby9m29s0awh8k8xdp3llnr8ql0rf9-nixos-system-tejingdesk-18.09.1446.db561c90ef3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x3sby9m29s0awh8k8xdp3llnr8ql0rf9-nixos-system-tejingdesk-18.09.1446.db561c90ef3.drv’ failed
```

### Steps to reproduce

It seems fairly clear this issue would arise for anyone installing steam on 18.09 without the relevant file already cached.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3269.14f9ee66e63 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.09.1446.db561c90ef3"`
 - channels(tejing): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51476
