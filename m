From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: move db62 to propagatedBuildInputs.
Date: Sat, 01 Sep 2018 13:51:14 +0000
Message-ID: <45878.c417861159@nixpkgs.nixlore.dev>
In-Reply-To: <45878@nixpkgs.nixlore.dev>
References: <45878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45878#issuecomment-417861159
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, since the Haskell `BerkeleyDBXML` package (which I don't use) is currently the only package in nixpkgs that depends on `dbxml`.

However, we use `dbxml` in some of our own software. Here we explicitly need to specify `db62` as a build input, even though our software does not use Berkeley DB directly, due to the `db.h` include in Berkeley DB XML's headers:

https://github.com/danieldk/nix-home/blob/bf745ff9ef3933ae9be717654d827aafe18a19c6/overlays/30-alpinocorpus.nix#L19
