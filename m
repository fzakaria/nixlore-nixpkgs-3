From: "viscropst" <viscropst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Are there any package include libdbus-1.so.3 in nixpkgs
Date: Mon, 06 Apr 2020 14:47:07 +0000
Message-ID: <84480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84480
X-GitHub-Login: viscropst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

it's says not found when I start the teamviewer on nixos.

### Steps to reproduce

1.download the teamviewer tarball
2.start the tv_bin/teamviewerd

## Technical details

The result of "nix-info -m"
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.03beta1088.0bb35152be8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta1088.0bb35152be8, nixos-20.03-20.03"`
 - channels(mwex): `"nixos-20.03-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
The result of 'ldd tv_bin/teamviewerd'
```
linux-vdso.so.1 (0x00007ffd3403b000)
	libdl.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libdl.so.2 (0x00007fee789af000)
	libdbus-1.so.3 => not found
	librt.so.1 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/librt.so.1 (0x00007fee789a5000)
	libm.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libm.so.6 (0x00007fee78865000)
	libpthread.so.0 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libpthread.so.0 (0x00007fee78844000)
	libc.so.6 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libc.so.6 (0x00007fee78685000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fee789b6000)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84480
