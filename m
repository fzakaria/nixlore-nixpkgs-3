From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Haskell dependency when installing a haskellPackage
Date: Tue, 28 Mar 2017 16:25:46 +0000
Message-ID: <24398.c289825817@nixpkgs.nixlore.dev>
In-Reply-To: <24398@nixpkgs.nixlore.dev>
References: <24398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24398#issuecomment-289825817
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm right, [`msgpack`](https://hackage.haskell.org/package/msgpack) wants `binary (==0.7.*)` whereas the latest [`binary`](https://hackage.haskell.org/package/binary) is 0.9.0.0.

That being said, does Nixpkgs only ever keep the latest version (at the time of the channel update) of a Haskell library around? Or equivalently, does that mean any Haskell package that currently is installable through Nixpkgs that uses binary is compatible with binary 0.9.0.0?
