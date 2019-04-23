From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix build
Date: Tue, 23 Apr 2019 21:09:08 +0000
Message-ID: <60122.c485975567@nixpkgs.nixlore.dev>
In-Reply-To: <60122@nixpkgs.nixlore.dev>
References: <60122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60122#issuecomment-485975567
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `XFT_PACKAGE=--libs=\{-lX11 -lXft\}` construct was never really valid in the first place, because it was subject to shell splitting even prior to 0.7.2.

What has changed in this regard is not the way builds are handled in `nixpkgs`1, but it seems that 0.7.2 now is checking whether those flags are actually correct. Using `XFT_PACKAGE=--libs={-lX11 -lXft}` (btw. those backslashes used before are a no-op within `"`-style strings) the passed argument to `make` is actually `XFT_PACKAGE=--libs={-lX11` and the build worked anyway because later in `build.lua`, the linker arguments are queried via `pkg-config` [regardless](https://github.com/davidgiven/wordgrinder/blob/48f8cbfb0fdfc4c5c3bff691114174e8d5705ddc/build.lua#L374) of what you pass to make.

So using [`makeFlagsArray`](https://nixos.org/nixpkgs/manual/#build-phase) gets rid of the shell splitting.

---
**1** It might however change one day if we leverage [`__structuredAttrs`](https://github.com/NixOS/nix/commit/6de33a9c675b187437a2e1abbcb290981a89ecb1) in `stdenv` so that we no longer have the shell splitting issue.
