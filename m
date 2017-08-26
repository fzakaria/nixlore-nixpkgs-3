From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Would an additional platform check GHC version for Windows Subsystem for Linux make sense?
Date: Sat, 26 Aug 2017 08:08:30 +0000
Message-ID: <28471.c325100994@nixpkgs.nixlore.dev>
In-Reply-To: <28471@nixpkgs.nixlore.dev>
References: <28471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28471#issuecomment-325100994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @peti.

To me personally, WSL itself doesn't seem worth building all Haskell stuff twice on Hydra, and having `--disable-large-address-space` for everyone would decrease [GC performance](https://ghc.haskell.org/trac/ghc/ticket/9706#comment:18) by ~8 %.  I wonder if this would be a good candidate for some hack replacing the runtime without recompiling, e.g. via `pkgs.replaceDependency`.
