From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libguestfs fails install test on unstable
Date: Tue, 12 Feb 2019 18:34:13 +0000
Message-ID: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Getting the following error when upgrading and using the `vagrant` package.
```checking for references to /build/ in /nix/store/d9vkvwprmgqsnnr2f8qzfkqpz3b6hya8-libguestfs-1.38.6...
running install tests
Formatting 'disk1.img', fmt=qcow2 size=10737418240 cluster_size=65536 lazy_refcounts=off refcount_bits=16
*stdin*:2: libguestfs: error: appliance closed the connection unexpectedly.
This usually means the libguestfs appliance crashed.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
*stdin*:2: libguestfs: error: /nix/store/c26rlypsamd67drz7wnwc8c43y1d80js-qemu-3.1.0/bin/qemu-kvm exited with error status 1.
To see full error messages you may need to enable debugging.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
*stdin*:2: libguestfs: error: guestfs_launch failed.
This usually means the libguestfs appliance failed to start or crashed.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
builder for '/nix/store/p23isynmizyk60pzb5452b9gnd86flir-libguestfs-1.38.6.drv' failed with exit code 1
```

### Steps to reproduce

- Include `vagrant` in user packages in `configuration.nix`
- Update channel to latest in master (36f31600749)
- run `sudo nixos-rebuild switch`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.20, NixOS, 19.03pre168613.ffc604e5579 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I also tried with the current default 4.14 kernel in master but it had the same result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55656
