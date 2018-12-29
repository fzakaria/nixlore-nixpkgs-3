From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.7 -> 1.3.8
Date: Sat, 29 Dec 2018 04:17:06 +0000
Message-ID: <53018.r188394530@nixpkgs.nixlore.dev>
In-Reply-To: <53018@nixpkgs.nixlore.dev>
References: <53018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53018#pullrequestreview-188394530
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, and binaries execute, on darwin.

Using `nix-review` to build all dependencies, there's an indirect dependency with a failure which appears to be completely unrelated to this PR (`python2.7-pyarrow` cannot be tested when sandboxed in a manner that prevents binding to localhost; on the same environment, the issue reproduces with `nix-build --check -A pkgs.python27Packages.pyarrow` against master).

Reviewed-by: charles-dyfis-net <charles-dyfis-net@users.noreply.github.com>
