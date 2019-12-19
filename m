From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: allow static build
Date: Thu, 19 Dec 2019 01:12:15 +0000
Message-ID: <75901.c567284241@nixpkgs.nixlore.dev>
In-Reply-To: <75901@nixpkgs.nixlore.dev>
References: <75901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75901#issuecomment-567284241
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a step forward to allow static building pandoc.

@malbarbo FYI [static-haskell-nix](https://github.com/nh2/static-haskell-nix) can already build `pandoc` statically, see #43795

> * [x] pandoc

If your plan is to build Haskell executables statically using nixpkgs only, then the most efficient path to that might be to help me with merging `static-haskell-nix` into nixpkgs, or more concretely, to remove open blockers that prevent it (in particular #61575, because for TemplateHaskell we need both `.so`s and `.a`s and `pkgsStatic` only does `.a`s).

---

Your lua improvements are still appreciated though, and there's also this related issue you may want to subscribe to:

https://github.com/nh2/static-haskell-nix/blob/d24dea3d46a727e1cd93e67458ce2768109efe0a/survey/default.nix#L939-L941
