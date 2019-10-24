From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: import errors namespace packages since setuptools egg/wheel change
Date: Thu, 24 Oct 2019 06:23:04 +0000
Message-ID: <71826.c545764465@nixpkgs.nixlore.dev>
In-Reply-To: <71826@nixpkgs.nixlore.dev>
References: <71826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71826#issuecomment-545764465
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The analysis is correct, `PYTHONPATH` does indeed not load `.pth` files which is how namespace packages are implemented.

For twisted the reason it now works is that, by executing it in the `postFixup`, it is already correctly "wrapped" (actually, injected), and thus able to load the `.pth` files (`site.addsitedir`). `NIX_PYTHONPATH` was inplemented as an alternative to exactly this, so it would deal with `.pth` files.
