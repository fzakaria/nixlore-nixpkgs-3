From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel broken on darwin
Date: Wed, 19 Feb 2020 21:47:28 +0000
Message-ID: <80440.c588488322@nixpkgs.nixlore.dev>
In-Reply-To: <80440@nixpkgs.nixlore.dev>
References: <80440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80440#issuecomment-588488322
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bazel build is passing LDFLAGS flags to the compiler instead of the linker. Those should be prefixed with `-Wl,` or moved somewhere else.

https://github.com/NixOS/nixpkgs/blob/43a775649ce6c8a6d2b1d7bea8ccccd6eac72468/pkgs/development/tools/build-managers/bazel/default.nix#L345
