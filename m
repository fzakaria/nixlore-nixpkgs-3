From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Sun, 19 May 2019 08:21:19 +0000
Message-ID: <60668.c493737072@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-493737072
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed it. When I revert #57017, I get the same `cargoSha256` as 19.03.

Maybe this change should be reverted? Since NixOS is not a rolling distribution and people run both stable and unstable, it would really be nice if package sets and overlays work on both versions. This also makes backporting changes easier.
