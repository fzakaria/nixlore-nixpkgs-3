From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Thu, 31 Oct 2019 08:38:05 +0000
Message-ID: <71797.c548266368@nixpkgs.nixlore.dev>
In-Reply-To: <71797@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#issuecomment-548266368
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please get rid of removing those `__init__` files. Users should always use `python.withPackages` or `python.buildEnv`, and users of Python 2 can use `python.buildEnv` and pass `ignoreCollisions` to work around the issue with namespace packages.
