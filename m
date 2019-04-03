From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hpcups crash in libImageProcessor
Date: Wed, 03 Apr 2019 21:53:32 +0000
Message-ID: <58949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58949
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Printing with a HP Color LaserJet printer fails due to a crash in the `hpcups` filter
when using the driver "hpcups 3.19.1"

With the "CUPS+Gutenprint v5.2.14" driver printing works.

```
# dmesg
hpcups[2415]: segfault at 17a3000 ip 00007f261fb9902f sp 00007fff2cf18930 error 6 in libImageProcessor-x86_64.so[7f261fb96000+6e000]
```

```
# journalctl -u cups
cupsd[1261]: Started filter /nix/store/vm4qjbiy907l5xzpvjb8l04yljai53gq-cups-progs/lib/cups/filter/bannertopdf (PID 13999)
cupsd[1261]: Started filter /nix/store/vm4qjbiy907l5xzpvjb8l04yljai53gq-cups-progs/lib/cups/filter/pdftopdf (PID 14000)
cupsd[1261]: Started filter /nix/store/vm4qjbiy907l5xzpvjb8l04yljai53gq-cups-progs/lib/cups/filter/gstoraster (PID 14001)
cupsd[1261]: Started filter /nix/store/vm4qjbiy907l5xzpvjb8l04yljai53gq-cups-progs/lib/cups/filter/hpcups (PID 14002)
cupsd[1261]: Started backend /nix/store/vm4qjbiy907l5xzpvjb8l04yljai53gq-cups-progs/lib/cups/backend/hp (PID 14003)
hpcups[14002]: prnt/hpcups/HPCupsFilter.cpp 647: DEBUG: imageProcessorStartPage failed result = 2
```

### Steps to reproduce

Try to print anything, a test page would do

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev
copying path '/nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
error: restoring parent mount namespace: Invalid argument
```

oops.. let's try again:

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.32, NixOS, 19.03beta171931.3a4ffdd38b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03beta171931.3a4ffdd38b5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58949
