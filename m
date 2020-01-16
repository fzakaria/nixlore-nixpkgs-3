From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Thu, 16 Jan 2020 01:23:49 +0000
Message-ID: <77796.c574936566@nixpkgs.nixlore.dev>
In-Reply-To: <77796@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-574936566
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't build for me, because `operon` tests fail. I suspect this has something to do with it trying to write to non-writable paths, but it's inconsequential enough that I think just adding `--ignore=tests/test_operon.py` is fine.

FWIW you should run `nix path-info -S <path to your built derivation>`. (In any case the previous derivation doesn't build and the built derivation is 9M so it should be fine).
