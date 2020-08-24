From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Optimization compiler aocc
Date: Mon, 24 Aug 2020 16:18:55 +0000
Message-ID: <80626.c679227382@nixpkgs.nixlore.dev>
In-Reply-To: <80626@nixpkgs.nixlore.dev>
References: <80626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80626#issuecomment-679227382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compiler itself works fine / there is no requirement missing, nix just uses a lot of environment magic to make /include directories discoverable for the compiler.

If the compiler builds, then what you have is `aocc-unwrapped`, and what you need is a wrapped compiler. It might work to `aocc = wrapCC aocc-unwrapped`, but that might not align the c++ runtime correctly, in which case you need to `wrapCCWith` with `libcxx` taken somewhere from LLVM. I might also be wrong, I'm not an expert on this.
