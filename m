From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for PEP 513 "manylinux1" wheels
Date: Thu, 21 Nov 2019 14:40:53 +0000
Message-ID: <71935.c557114412@nixpkgs.nixlore.dev>
In-Reply-To: <71935@nixpkgs.nixlore.dev>
References: <71935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71935#issuecomment-557114412
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages and lists for manylinux https://github.com/NixOS/nixpkgs/pull/73866.

I am not sure what to do with the configuration of manylinux. Right now it is very strict, changing the configuration requires you to essentially rebuild Python. Claiming manylinux compatibility is in my opinion not correct. The environment variable seems like a useful middleground, however, we should then have variables for `manylinux1`, `manylinux2010` and `manylinux2014`, which is maybe too much.

I'm playing now a bit with `poetry2nix` (cc @adisbladis). Claiming `manylinux` compatibility is very useful in order to be able to lock a file, even when it downloads "broken" wheels. Maybe we just should not protect users.
