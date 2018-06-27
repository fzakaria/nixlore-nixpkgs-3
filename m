From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [callCabal2nix] copyFile: does not exist (No such file or directory) due to symlink file.
Date: Wed, 27 Jun 2018 14:15:25 +0000
Message-ID: <42550.c400687396@nixpkgs.nixlore.dev>
In-Reply-To: <42550@nixpkgs.nixlore.dev>
References: <42550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42550#issuecomment-400687396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround exists right now, by manually calling the `cabal2nix` tool and passing the `--subpath` option. It basically makes the builder `cd` into a subdirectory of `src`, so if pick the parent directory of your current `src`, the symlinks will work again.

The downside is that the `src` is bigger than necessary, which may cause unnecessary rebuilds when irrelevant parts of `src` change. If that's a concern, although I guess not, you could use `filterSource` to prevent that issue.

To make this approach work better in your example, you need a `callCabal2nix` that passes the extra arguments to `haskellSrc2nix`. This should be achievable with some attrset filtering in `callCabal2nix` ( `pkgs/development/haskell-modules/make-package-set.nix`).
