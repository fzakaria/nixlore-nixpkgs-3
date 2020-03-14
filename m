From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sat, 14 Mar 2020 13:32:01 +0000
Message-ID: <81626.c599061306@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599061306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current state, pipewire failed to build locally :

```
~/code/nixpkgs $ nix-build -A pipewire
these derivations will be built:
  /nix/store/zc751l689701dkij0am856b8wsdh4mpp-pipewire-0.3.1.drv
building '/nix/store/zc751l689701dkij0am856b8wsdh4mpp-pipewire-0.3.1.drv'...
unpacking sources
unpacking source archive /nix/store/xf8mm0l2vdccxjpf0ivfwb80ajy19yl5-source
source root is source
patching sources
applying patch /nix/store/iqpzng8a28wbxprll224qrkczmkh9hn5-42993d1402042dfbd023b3afe099c39709618daf.patch
patching file src/daemon/systemd/user/meson.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/daemon/systemd/user/meson.build.rej
builder for '/nix/store/zc751l689701dkij0am856b8wsdh4mpp-pipewire-0.3.1.drv' failed with exit code 1
error: build of '/nix/store/zc751l689701dkij0am856b8wsdh4mpp-pipewire-0.3.1.drv' failed
```

EDIT : After some checks, it seems this patch has been merged upstream :) Removing the patch from the derivation fixed the issue.
