From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange behaviour of pkgs.vimb
Date: Mon, 13 Aug 2018 13:18:09 +0000
Message-ID: <44982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44982
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vimb (wrapped) breaks user-environment builder. vimb-unwrapped installes fine.

### Steps to reproduce

```
$ nix-env -iA nixos.vimb
installing 'vimb-3.1.0'
these derivations will be built:
  /nix/store/qgsl90w4hxczsd51sq4n7wdnz3nvg6c1-vimb.desktop.drv
  /nix/store/y1jidigz92bj4yyq620n9w7bgab42znx-vimb-3.1.0.drv
these paths will be fetched (6.41 MiB download, 22.39 MiB unpacked):
  /nix/store/28gwxsp6ma5502855ip3vdgrkf04327w-ffmpeg-0.10.16
  /nix/store/54c3ycy2b3jhks2avmdylfqj0yyhi3hq-vimb-3.1.0
  /nix/store/6ra6yavm6jdll4744i7w9nwfqrcm1bmn-hook
  /nix/store/fyl30hr1kgjadfjhny6zp32g3ry569by-gst-ffmpeg-0.10.13
  /nix/store/gf75hxlmpw0iam4z3pqi1ni6yp7amp3n-hook
  /nix/store/lnzw4blf5s7bjnqx9zbyv0h28y27a6jr-gst-plugins-ugly-0.10.19
  /nix/store/q4y8mjkc3091rdkivxixqs0c8687zyj9-gst-plugins-bad-0.10.23
  /nix/store/s2179k81qlljd647ckcbls5m9d69ymkr-gst-plugins-good-0.10.31
copying path '/nix/store/gf75hxlmpw0iam4z3pqi1ni6yp7amp3n-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/q4y8mjkc3091rdkivxixqs0c8687zyj9-gst-plugins-bad-0.10.23' from 'https://cache.nixos.org'...
copying path '/nix/store/s2179k81qlljd647ckcbls5m9d69ymkr-gst-plugins-good-0.10.31' from 'https://cache.nixos.org'...
copying path '/nix/store/lnzw4blf5s7bjnqx9zbyv0h28y27a6jr-gst-plugins-ugly-0.10.19' from 'https://cache.nixos.org'...
copying path '/nix/store/28gwxsp6ma5502855ip3vdgrkf04327w-ffmpeg-0.10.16' from 'https://cache.nixos.org'...
copying path '/nix/store/6ra6yavm6jdll4744i7w9nwfqrcm1bmn-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/54c3ycy2b3jhks2avmdylfqj0yyhi3hq-vimb-3.1.0' from 'https://cache.nixos.org'...
building '/nix/store/qgsl90w4hxczsd51sq4n7wdnz3nvg6c1-vimb.desktop.drv'...
copying path '/nix/store/fyl30hr1kgjadfjhny6zp32g3ry569by-gst-ffmpeg-0.10.13' from 'https://cache.nixos.org'...
building '/nix/store/y1jidigz92bj4yyq620n9w7bgab42znx-vimb-3.1.0.drv'...
building '/nix/store/hdwzxz1r2xqm016asl03kp615kxfqw1j-user-environment.drv'...
error: getting status of '/nix/store/xvi36npdhfk22b728118p03jw89frirl-vimb-3.1.0/share/icons/hicolor/16x16/apps/vimb.png': No such file or directory
builder for '/nix/store/hdwzxz1r2xqm016asl03kp615kxfqw1j-user-environment.drv' failed with exit code 1
error: build of '/nix/store/hdwzxz1r2xqm016asl03kp615kxfqw1j-user-environment.drv' failed
```

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.17.14, NixOS, 18.03.133065.e42c07d78a1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(balsoft): `"nixpkgs-18.09pre147700.03e47c388ac"`
 - channels(root): `"nixos-18.03.133069.bfeab2f4615"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44982
