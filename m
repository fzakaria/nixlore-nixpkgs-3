From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Mon, 24 Aug 2015 22:35:20 +0000
Message-ID: <9312.c134400892@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312#issuecomment-134400892
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other possibility would be to replace stdenv.mkDerivation, similarly to overrideCabal in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/default.nix#L38, but either way the implementation will be tied to stdenv. 
Perhaps we could move customisation.nix into pkgs/, since NixOS's only use is https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing.nix#L181 and that is to override a package. (hydraJob would move to attrSets)
