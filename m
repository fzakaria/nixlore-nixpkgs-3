From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Fri, 15 May 2020 21:38:51 +0000
Message-ID: <85542.c629504730@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-629504730
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion is that this should definitely not be used by default on any platform not built by Hydra. Rust is an important enough dependency nowadays that requiring bootstrapping would make Nix effectively unusable on platforms with generally slow hardware, including armv6l, armv7l and, in the future, RISC-V.

For example, a recent build of rustc took ~3h on my ODROID-XU4 (armv7l), while LLVM took 7h. Using the bootstrapping chain in this PR, that results in over 2.5 days of building.

Cross-compiling should somewhat alleviate this issue, but right now cross is not really usable for non-trivial systems because too many packages fail to build.

If we were to use the binary seed approach, who would be responsible for building the bootstrap tarballs for the more obscure platforms? I am particularly concerned about this because the most recent stdenv bootstrap update simply ignored armv6l and armv7l, breaking these platforms for over a month.
