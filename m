From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Fri, 17 Aug 2018 16:55:58 +0000
Message-ID: <44529.c413926479@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-413926479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar wrote:

> Would not it be better to add `vte-2.91` to https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs?

That would be a good solution in principle, but unfortunately that name lookup returns a simple identifier (like `vte`), not a binding (like `vte = gnome3.vte`). Therefore, we cannot map to `gnome3.vte` at this place. It would be nice if we could, but alas that's not how the code currently works.
