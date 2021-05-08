From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sat, 08 May 2021 15:14:57 +0000
Message-ID: <23912.c835398683@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-835398683
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any activity on this? I've a build failing, even though boot.tmpOnTmpfs is set to false
```
^[error: builder for '/nix/store/vmvgis89265yki26i34750m3gr698dkd-wezterm-nightly-20210502-nightly.drv' failed with exit code 101;
       last 10 log lines:
       > warning:   379 | }
       > warning:       | ^
       > warning: compilation terminated.
       > warning: harfbuzz/src/hb-ot-layout.cc:1991:1: fatal error: error writing to /build/ccYnkJ0r.s: No space left on device
       > warning:  1991 | }
       > warning:       | ^
       > warning: compilation terminated.
       >
       > LLVM ERROR: IO failure on output stream: No space left on device
       > error: build failed
       For full logs, run 'nix log /nix/store/vmvgis89265yki26i34750m3gr698dkd-wezterm-nightly-20210502-nightly.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/ybhcyd5slkgfmmb4r3y2hiwrr0zypayq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/38zidvjdgdip4wqxyx1ikm744h82zhvs-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9zmhgaigdy9pnfj1281h9zv1qgpiq2vd-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rwzb0p96mmm5j5a3qq5c5xvn65jnvjdp-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6r75i6z5hb1ck3cblx4rr13xhgn5mzh-nixos-system-kartoffel-21.05.20210506.6358647.drv' failed to build
warning: Git tree '/var/src/machine-config' is dirty
building the system configuration...
warning: Git tree '/var/src/machine-config' is dirty
building '/nix/store/vmvgis89265yki26i34750m3gr698dkd-wezterm-nightly-20210502-nightly.drv'...
^C

<pinpox/nixos> on  main [±] via 🌙 took 3m10s
✦ ×  df -h /tmp
Filesystem                                              Size  Used Avail Use% Mounted on
/dev/disk/by-uuid/8dcfb3f0-4dba-4c32-af96-84024706ff76  472G  128G  321G  29% /
```
