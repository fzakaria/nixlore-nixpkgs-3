From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add django raster
Date: Wed, 30 Mar 2016 15:56:30 +0000
Message-ID: <14007.c203500753@nixpkgs.nixlore.dev>
In-Reply-To: <14007@nixpkgs.nixlore.dev>
References: <14007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14007#issuecomment-203500753
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `django` should point to the latest version and all packages that depend on ANY version of `django` should have `django` in their `propagatedBuildInputs`. Then, it is up to the user to use `overridePackages` to set `django` to the version of `django` they want. All plugins will then also be build for this `django` version.

I will make the same changes with `numpy`/`scipy`
