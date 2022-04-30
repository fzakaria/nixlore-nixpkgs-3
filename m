From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Sat, 30 Apr 2022 15:09:02 +0000
Message-ID: <87909.c1114003882@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1114003882
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've built release-small on aarch64. Everything builds, except:

- Building `tarball` runs out of memory while evaluating Nixpkgs - I think this is an issue with my Hydra setup, not this patch
- `qemu`, `qemu_kvm`, and `webkitgtk` all depend on `cdparanoia`, which fails. `cdparanoia` invokes `aarch64-unknown-linux-gnu-gcc`; weirdly, `gcc-wrapper` doesn't wrap that binary, so it tries to invoke unwrapped GCC, which can't find libraries.
