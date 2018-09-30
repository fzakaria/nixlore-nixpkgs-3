From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup not patchelfing all its downloaded binaries
Date: Sun, 30 Sep 2018 04:33:50 +0000
Message-ID: <47374.c425694041@nixpkgs.nixlore.dev>
In-Reply-To: <47374@nixpkgs.nixlore.dev>
References: <47374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47374#issuecomment-425694041
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconded! This affects me both when compiling WASM and RISC-V.

Oddly, it does appear as though rust-lld is being having ld linked to the nix store, but `libstdc++.so.6` is still a problem.

Even more bizarrely, the IDEA IDE doesn't seem to have that problem, but instead has trouble finding the linker script.
