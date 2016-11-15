From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Tue, 15 Nov 2016 14:18:26 +0000
Message-ID: <20386.c260652602@nixpkgs.nixlore.dev>
In-Reply-To: <20386@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#issuecomment-260652602
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tox is typically used to test against multiple Python versions. We're already doing that with Nix, so we shouldn't invoke `tox`.

> Why aren't the tests running when nix executes this?

As I wrote before:

> By default it runs pythons setup.py test.
> 
> Sometimes, another test runner is needed. See python-packages.nix for examples where the checkPhase is passed to buildPythonPackage.

See also the commits in https://github.com/FRidh/nixpkgs/tree/worm.
