From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does hasActiveLibrary disable parallel builds for Haskell packages?
Date: Sun, 08 Mar 2015 12:25:00 +0000
Message-ID: <6709.c77746016@nixpkgs.nixlore.dev>
In-Reply-To: <6709@nixpkgs.nixlore.dev>
References: <6709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6709#issuecomment-77746016
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of https://ghc.haskell.org/trac/ghc/ticket/4012 which with nix causes the package id problems if you fetch packages from different sources (such as build some packages locally and fetch some from Hydra). I think it should be safe to turn on parallel builds again for 7.10 though and see if there are any problems with that.
