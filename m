From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Thu, 09 Feb 2017 13:42:29 +0000
Message-ID: <22585.c278643617@nixpkgs.nixlore.dev>
In-Reply-To: <22585@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#issuecomment-278643617
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3.2.3 there is a [`PYTHONHASHSEED`](https://docs.python.org/3.5/using/cmdline.html#envvar-PYTHONHASHSEED) env var.
> If this variable is not set or set to random, a random value is used to seed the hashes of str, bytes and datetime objects

It also influences sets. When doing a `x in {'a', 'b', 'c'}` the set is converted to a `frozenset`. If `PYTHONHASHSEED` is set to 0, then no hashing is done and the order should be preserved (even though sets have no order).

Unfortunately, the bytecode is still not deterministic.
