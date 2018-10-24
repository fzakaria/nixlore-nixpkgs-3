From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor another ~100 package from python-packages.nix -> python-modules
Date: Wed, 24 Oct 2018 18:51:00 +0000
Message-ID: <48633.c432783290@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633#issuecomment-432783290
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pyproject.toml will probably still need some time to establish. At the moment I don't see how c-extension can be build using this.

`pyproject.toml` will specify that `setuptools` will be used as build system, and from there on everything is the same as it is now. It's a step in the right direction, giving access to dependencies in a easier way. However, we still have to do the hardest part: dependency resolution across the whole package set.
