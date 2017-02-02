From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Thu, 02 Feb 2017 11:30:42 +0000
Message-ID: <17625.c276933588@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-276933588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we conclude that we go for `package_V_V` and that the manual should be updated to reflect this decision?

---

I actually think if the range of versions is small for a certain package that it should be fine to just use `packageXX` as well. E.g., in the case of Python we only expose 2.7 to 3.5. We don't include minor versions (e.g. 3.5.2). We do have 2 and 3, but I think to anyone using these packages it would be obvious what it would refer to. 

With `spidermonkey` that's not really the case. Version numbers can be very different, so there it would be good to use a method which is unambiguous, like `package_V_V`.

However, while I think it's clear what the Python version digits imply, it might not be the case when we would support multiple versions of `pypy`. In that case you would have to refer to the Python language version, and the PyPy version, so you might get something like `pypy3_5_5` to refer to version 5.5 of the Python 3 compatible PyPy interpreter.
