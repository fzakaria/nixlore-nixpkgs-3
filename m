From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell -p pythonPackages.setuptools" not working
Date: Sat, 18 Mar 2017 16:14:03 +0000
Message-ID: <24011.c287556223@nixpkgs.nixlore.dev>
In-Reply-To: <24011@nixpkgs.nixlore.dev>
References: <24011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24011#issuecomment-287556223
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find it weird that it worked with 'mechanize' (arbitrary package) but not 'setuptools' though...

`mechanize` uses `buildPythonPackage` which adds `python`. `setuptools` is build differently.

> > We can add python to propagatedBuildInputs for consistency.
> Yes please :-)

Let's wait till Hydra has catched up since this is a mass-rebuild.
