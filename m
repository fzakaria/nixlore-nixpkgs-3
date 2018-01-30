From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz build failure when using custom store location
Date: Tue, 30 Jan 2018 13:19:44 +0000
Message-ID: <34419.c361590796@nixpkgs.nixlore.dev>
In-Reply-To: <34419@nixpkgs.nixlore.dev>
References: <34419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34419#issuecomment-361590796
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Nix sets:
```
sandbox-paths = /bin/sh=/lab/epg_st_sandbox/ezriefr/testing/pc_nix_store/nix/store/drrv7jxfp6g01g072cvgyywigj9y2394-busybox-1.27.2/bin/busybox
```
This is not sufficient to build e.g. `xz` with a sandbox. In that case, bash is needed and so we need to extend the `nix.conf` to have e.g.
```
build-sandbox-paths = /bin/sh=/lab/epg_st_sandbox/ezriefr/testing/pc_nix_store/nix/store/x68a3c96512pbk2dvcdba1mjj0ns83yj-bash-4.4-p12/bin/bash /lab/epg_st_sandbox/ezriefr/testing/pc_nix_store/nix/store/qbw26zwqdf08p6kw62m3fz6mrvgldksx-glibc-2.25-123 /lab/epg_st_sandbox/ezriefr/testing/pc_nix_store/nix/store/x68a3c96512pbk2dvcdba1mjj0ns83yj-bash-4.4-p12
```
as is done by NixOS in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-daemon.nix.
