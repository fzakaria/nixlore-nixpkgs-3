From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.haskellPlatform does not ghc-pkg check ?
Date: Sat, 22 Mar 2014 08:15:04 +0000
Message-ID: <1987.c38345858@nixpkgs.nixlore.dev>
In-Reply-To: <1987@nixpkgs.nixlore.dev>
References: <1987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1987#issuecomment-38345858
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known deficiency in the ghc-wrapper script. Internal packages, i.e. packages that belong to the GHC distribution, don't show up during ghc-pkg list. Nonetheless, these packages do exist and they will be found just fine during compilation.

If this error message concerns you, then you might want to checkout out the `ghcWithPackages` function. https://nixos.org/wiki/Haskell#Customized_GHC_environment has some documentation about that.
