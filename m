From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Sat, 13 Aug 2016 20:04:09 +0000
Message-ID: <17670.c239638915@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-239638915
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That happens because the `Cargo.toml` file of parity specified a custom URL for a dependency at https://github.com/ethcore/parity/blob/master/Cargo.toml#L29

Unfortunately I don't know how to work around this - you need to fetch this dependency manually via `fetchgit` or similar and put it somehow in the right place.
