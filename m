From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build more slow python packages in Hydra
Date: Tue, 09 May 2017 07:51:31 +0000
Message-ID: <25630.c300088802@nixpkgs.nixlore.dev>
In-Reply-To: <25630@nixpkgs.nixlore.dev>
References: <25630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25630#issuecomment-300088802
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package sets are overridden in `release.nix` with empty sets so that won't work. In any case, in my opinion what Hydra should build is independent of the package set. 

We could add a few more packages, like shiboken, to `release.nix`.
What is more important in my opinion (as I stated [before](https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-298896619)) is to have a Hydra job that builds the Python package set and use as input a tested revision, so `nixpkgs-channels/nixpkgs-unstable`, etc.
