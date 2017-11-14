From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [wip] kernel: attempt to rerun unpackPhase if sthg fishy (e.g. buildRoot unset)
Date: Tue, 14 Nov 2017 03:40:36 +0000
Message-ID: <31463.c344137133@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463#issuecomment-344137133
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Ive defined an overlay
```
  mptcp-local = super.pkgs.linux_mptcp.override ({
    # NIX_DEBUG=8;
    src= super.lib.cleanSource /home/teto/mptcp;
    modDirVersion="4.9.60+";
  });
```
and when I run 
`nix-shell -A mptcp-local ~/nixpkgs --show-trace `
it starts doing stuff while I would expect it to do nothing (but installs kernel buildInputs such as bash)
```
warning: dumping very large path (> 256 MiB); this may run out of memory
these derivations will be built:
  /nix/store/pcvwpjxj8xyb0gfn2if000l28zb17xyi-linux-config-4.9.60-mptcp_v0.93.drv
building path(s) ‘/nix/store/4rc658fxvc140mb8qrwcjvkdv4xq51xx-linux-config-4.9.60-mptcp_v0.93’
unpacking sources
unpacking source archive /nix/store/529lr785fp8nyx2m2dq7rdyw2avw1a87-mptcp
source root is mptcp
patching sources
stripping FHS paths in `./tools/lguest/Makefile'...
stripping FHS paths in `./tools/build/Makefile.include'...
stripping FHS paths in `./tools/build/Makefile'...
stripping FHS paths in `./tools/build/feature/Makefile'...
stripping FHS paths in `./tools/build/tests/ex/Makefile'...

```
