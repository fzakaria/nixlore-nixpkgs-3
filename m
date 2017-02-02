From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Thu, 02 Feb 2017 22:05:27 +0000
Message-ID: <22388.c277099256@nixpkgs.nixlore.dev>
In-Reply-To: <22388@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#issuecomment-277099256
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why you deprecate the explicit options instead of the generic `driverOptions`, because they can work happily side-by-side by just passing those options to `driverOptions` by default, which also has the advantage that for eg. `miimon` an integer can be passed instead of a string, so it's even more type-safe.
