From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Sun, 13 May 2018 08:27:30 +0000
Message-ID: <40353.r119646648@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#pullrequestreview-119646648
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> When building the package on python 3.6 it complaion about the unavailability of the package "ipaddress". it turns out that the package is enabled for python 3.2 or less.

That's because new versions of Python have it as part of `stdlib`.

> I removed that and build if for python36 and 35 successfully. 

No, that should not be done, because we should avoid shadowing standard library modules. The package `mail-parser` should *only* depend on `ipaddress` for older versions of Python.
