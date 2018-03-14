From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 19:47:57 +0000
Message-ID: <31263.c373151825@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373151825
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, except you would still need something like `LD_LIBRARY_PATH` to override Mesa/pulseaudio for Nix-built binaries (be it the actual `LD_LIBRARY_PATH` env var or `libglvnd`-like magic). You can patch `libglvnd` to look into `/run/opengl-driver` first, but that wouldn't be that different from just setting `LD_LIBRARY_PATH`, really. Just a bit cleaner.

In short, to clarify, my proposal

- non-Nix binaries on non-NixOS: we don't care,
- non-Nix binaries loaded with their ld-linux on NixOS: if they even run this means you have installed NixOS in parallel with another distro on the same disk, NixOS is not really designed for this, we don't care,
- non-Nix binaries loaded with our ld-linux on NixOS: `NIX_LD_LATE_RUNPATH` and/or `ld.so.cache` provide paths to the common libs your app doesn't explicitly override,
- Nix binaries on non-NixOS: `LD_LIBRARY_PATH`-wrapper like nixGL and/or `libglvnd` for `libGL` emulate NixOS environment, nix binaries work as if they are run under NixOS completely ignoring the host environment (unless you override it explicitly yourself),
- Nix binaries on NixOS: no changes.
