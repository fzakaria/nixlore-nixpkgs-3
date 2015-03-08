From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does hasActiveLibrary disable parallel builds for Haskell packages?
Date: Sun, 08 Mar 2015 09:38:23 +0000
Message-ID: <6709.c77740999@nixpkgs.nixlore.dev>
In-Reply-To: <6709@nixpkgs.nixlore.dev>
References: <6709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6709#issuecomment-77740999
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary because parallel building greatly increases the chances triggering the non-determinism in `ghc`'s package id computations, i.e. with parallel building enabled it's near impossible to mix locally built libraries with ones downloaded from Hydra: a3ffe238e73f5cbf97a6982a88c4879659113145. @Fuuzetsu can probably tell you more about the technical details.
