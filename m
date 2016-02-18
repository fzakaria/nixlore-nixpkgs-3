From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheel in separate function
Date: Thu, 18 Feb 2016 09:40:42 +0000
Message-ID: <12887.c185629090@nixpkgs.nixlore.dev>
In-Reply-To: <12887@nixpkgs.nixlore.dev>
References: <12887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12887#issuecomment-185629090
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I can understand that at some point you have to say, this is the smallest component that we consider for in the store. Otherwise you could go as far as making a store entry for the result after each phase. I think it makes sense to combine the build with the testing, and consider the result of that the product that ends up in the store. 

In practice I find, at least with Python packages, that sometimes some tests fail which can be disabled. Unfortunately I would have to recompile the package again then. With most Python packages that is not an issue, but with packages like numpy or scipy it is.

As @joelmo mentions this is exactly what `nix-shell` is good for. Currently it doesn't work so well with Python packages. Maybe that should indeed be improved first.
