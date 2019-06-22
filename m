From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VLC needs libaacs for encrypted Blu Ray
Date: Sat, 22 Jun 2019 02:53:26 +0000
Message-ID: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I think all it needs is libaacs in its buildInputs. I tried doing this myself, but ran into multiple build errors, which are seemingly not caused by the change... even just trying to rebuild it with no substantial changes (at 83ba5afcc9682b52b39a9a958f730b966cc369c5) gives me build errors. How is this building and why can't I build it??

```
configuring
fixing libtool script ./autotools/ltmain.sh
no configure script, doing nothing
sed: can't read config.h: No such file or directory
builder for '/nix/store/db0fcyq3f005549ksxwx7jrx4hz5jcbh-vlc-3.0.7.1.drv' failed with exit code 2
```

### Steps to reproduce

Try to rebuild VLC on your own.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs` (overridden during rebuild)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63641
