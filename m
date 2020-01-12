From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {python{Full,Packages},pypyPackages}: move unversioned aliases to aliases.nix
Date: Sun, 12 Jan 2020 08:40:21 +0000
Message-ID: <77535.c573394078@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535#issuecomment-573394078
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Require in-nixpkgs packages to use versioned names.

What do we gain by that? In principle we should have only one version of a package (set), but we indeed choose in some cases to have multiple versions. Would you say that, in case one goes from a single attribute to multiple, the single name should no longer be permitted and a versioned one should *always* be used?

About the `python` to `python2`, I pointed out in earlier PR's that I am against doing it this way, and prefer us to try to migrate it to Python 3 first, and when that is not possible, set it to `python2`. Otherwise we may end up repeating a lot of work.
