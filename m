From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extras_require in python packages
Date: Sun, 09 Jun 2019 10:17:30 +0000
Message-ID: <62833.c500201176@nixpkgs.nixlore.dev>
In-Reply-To: <62833@nixpkgs.nixlore.dev>
References: <62833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62833#issuecomment-500201176
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What to do with `extras_require` is up to the maintainer of a package. I recommend not adding these packages, because users can easily create an environment that includes those additional packages. We should not use options because that requires a rebuild of a package. One could make an exception in the case of applications, though again, composition is better done with a wrapper than through a rebuild.
