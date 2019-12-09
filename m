From: "Yumasi" <Yumasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pname for criterion conflicts with same name Haskell package
Date: Mon, 09 Dec 2019 21:55:00 +0000
Message-ID: <75354.c563457863@nixpkgs.nixlore.dev>
In-Reply-To: <75354@nixpkgs.nixlore.dev>
References: <75354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75354#issuecomment-563457863
X-GitHub-Login: Yumasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think there is a collision between the two, since you must prefix the Haskell package with...well `haskellPackages`, just like you need `pythonPackages` for Python, etc...

I have taken a look at how it is handled in other distributions. Arch just has a `Haskell-criterion` package, but in our case that would be redundant to call it that way.
On Gentoo, it’s `dev-haskell/criterion` because every Gentoo package is categorized anyway, and the Criterion unit testing framework is simply not packaged, but if it were it would be `dev-libs/criterion`.

Still, thanks to nixpkgs’ `haskellPackages` the conflict should be avoided, and an Haskell developer using Nix probably knows Haskell packages are prefixed with it.
