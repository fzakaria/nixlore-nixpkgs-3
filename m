From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.rlp fails to build
Date: Mon, 30 Jul 2018 16:55:00 +0000
Message-ID: <44224.c408934248@nixpkgs.nixlore.dev>
In-Reply-To: <44224@nixpkgs.nixlore.dev>
References: <44224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44224#issuecomment-408934248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `eth-utils` is not yet packaged in nixpkgs. It would be best to create a PR that adds that to nixpkgs and updates the expression for `python3Packages.rlp`.
Btw, last time `rlp` was updated to 1.0.1, it was first marked as broken in e00ddc62b2737304ade27d04da5a5d5751ae9ae6 by @FRidh and then reverted to 0.6.0 in 367a7ae138b55193d4ddea60940d01f2b10a5cb0 by @Profpatsch. However, packaging the new dependency is preferable.
