From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Tue, 31 Jan 2017 12:17:47 +0000
Message-ID: <22311.c276348849@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276348849
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `psycopg2` propagates `pkgs.postgresql`. I don't know what parts `psycopg2` actually needs, but I guess it only needs libraries so `pkgs.postgresql.lib` would sufficient.

In any case, you will still have collisions and I don't think there is any way to prevent that aside from setting a priority.

Note that you can add non-Python packages to `python.withPackages` and it will add them to that environment, no need to symlink twice.
