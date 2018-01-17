From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fritzconnection: init at 0.6.5
Date: Wed, 17 Jan 2018 10:10:27 +0000
Message-ID: <33878.c358257637@nixpkgs.nixlore.dev>
In-Reply-To: <33878@nixpkgs.nixlore.dev>
References: <33878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33878#issuecomment-358257637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. There is a package called `fritzconnection`, and it has a module inside it called `fritzconnection`. The module contains the `FritzXmlParser` class. This class is not exposed by the package, so the only way to get it is to import from the module directly.

Packages and modules in the current folder take precedence over `PYTHONPATH`, so in this case it will load the `fritzconnection` module first. However, in Python 3 such an import is not allowed, and so it will load the package instead and fail. Using `.fritzconnection` works because this is a relative import.

To conclude, upstream likely does not test against Python 3.
