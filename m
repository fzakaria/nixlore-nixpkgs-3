From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:45:43 +0000
Message-ID: <24537.c290939328@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290939328
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh can we perhaps detect namespace packages and strip comments from `__init__.py` if it matches the "official" `__init__.py` for namespace packages? I think `buildEnv` allows collisions between files with identical contents, so that should prevent the conflict in 99% of the cases I would assume.

For the remaining namespace packages not detected by this, we could fix up the `__init__.py` to match the officially recommended one in the build phase.
