From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addExtraLibrary, addExtraLibraries does not preserve haskell's .env derivation
Date: Tue, 19 Jul 2016 20:38:42 +0000
Message-ID: <14127.c233758161@nixpkgs.nixlore.dev>
In-Reply-To: <14127@nixpkgs.nixlore.dev>
References: <14127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14127#issuecomment-233758161
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why this behavior should be unexpected. When the compiler's environment is modified, Nix will build a new compiler environment (which is what `/nix/store/x3i26gmblcaj5l869sfm46rw05d0lipc-ghc-7.10.3.drv` refers too). There's no way to prevent that, and that build is super cheap and fast. I don't see what the problem is, really.
