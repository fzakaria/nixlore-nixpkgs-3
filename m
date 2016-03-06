From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Sun, 06 Mar 2016 21:54:51 +0000
Message-ID: <10874.c193003658@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-193003658
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then I think both ways could be done concurrently at the cost of even more complexity in the interim. `stdenvCross` could expose a special `callPackage` instead of `mkDerivation` that would pass in both the native and cross package using `__toString__` to default to the cross one.
