From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spl/zfs broken by 4.14.9 kernel bump
Date: Fri, 29 Dec 2017 11:56:50 +0000
Message-ID: <33164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33164
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/pull/33049 broke the spl module. The build fails at the configure step:

```
checking whether rpm is available... no
checking whether rpmbuild is available... no
checking whether spec files are available... yes (rpm/generic/*.spec.in)
checking whether dpkg is available... no
checking whether dpkg-buildpackage is available... no
checking whether alien is available... no
checking spl config... kernel
checking kernel source directory... /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source
checking kernel build directory... /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/build
checking kernel source version... 4.14.9
checking kernel file name for module symbols... Module.symvers
checking whether debugging is enabled... no
checking whether basic kmem accounting is enabled... no
checking whether detailed kmem tracking is enabled... no
checking whether modules can be built... no
configure: error: *** Unable to build an empty module.
builder for ‘/nix/store/wfdwqs8cm6ld81h563mxr4jnr854dhxz-spl-kernel-0.7.4-4.14.9.drv’ failed with exit code 1
```

### Steps to reproduce
nixos-rebuild with boot.supportedFilesystems = ["zfs"];

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - host os: `Linux 4.14.7, NixOS, 17.09.git.fded180 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33164
