From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: shared libs must be enabled for new ghcs
Date: Sat, 03 Oct 2015 10:10:44 +0000
Message-ID: <10170.c145234470@nixpkgs.nixlore.dev>
In-Reply-To: <10170@nixpkgs.nixlore.dev>
References: <10170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10170#issuecomment-145234470
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Ok, I agree. Can we perhaps add a new argument to the generic-builder.nix, like `usesTemplateHaskell` that is generated automatically by `cabal2nix` based on the `other-extensions` and `default-extensions` specified in the cabal file? Then we could selectively only disable derivations which need shared libraries.
