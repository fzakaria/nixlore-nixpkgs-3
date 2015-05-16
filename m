From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sat, 16 May 2015 20:14:21 +0000
Message-ID: <7792.c102678006@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-102678006
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Your builds are stable] because you build the Haskell package set yourself as nixpkgs moves so you end up with consistent env that you then use. Most people are probably going to end up mixing official hydra, local builds and maybe your Hydra too.

Yes, it's true that mixing packages from different Hydra servers is more likely to cause trouble. It's a good idea to download Haskell packages from one source only to reduce the likelihood of hitting this bug. As of now, the official `nixos-unstable` channel doesn't have any Haskell binaries (those are built in http://hydra.nixos.org/jobset/nixpkgs/haskell-updates only), so it's actually possible to chose either `hydra.cryp.to` or `hydra.nixos.org` as a source.
