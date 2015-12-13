From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a python package without adding it to PYTHONPATH
Date: Sun, 13 Dec 2015 19:39:37 +0000
Message-ID: <11423.c164290321@nixpkgs.nixlore.dev>
In-Reply-To: <11423@nixpkgs.nixlore.dev>
References: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-164290321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently a setupHook is used to set `PYTHONPATH`. Furthermore, binaries are wrapped and, upon execution, export `PYTHONPATH` as well.

How about we wrap the interpreter itself? If we would use the `setupHook` to set either `NIX_PYTHONPATH_<store_hash>` and then wrap the Python binary with `export PYTHONPATH=NIX_PYTHONPATH_<store_hash>`. Sure, it gets messy if you want to add anything to `PYTHONPATH` yourself, but I doubt you should to that on Nix anyway.

Guess it's somewhat like suggested in https://github.com/NixOS/nixpkgs/pull/7931
