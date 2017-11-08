From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 08 Nov 2017 18:15:09 +0000
Message-ID: <31150.c342906440@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-342906440
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyarly: building rust projects today occupies lots of disk space, since build products are stored per-project (in the `target` directory). With this solution, we would be able to:

1. add relevant buildInputs for each crate, to make crates ridiculously easy to deploy. This has to be done manually, so we certainly want to do this only once, since this is not particularly fun to do.

2. save a lot of disk space by sharing build products across projects. This does matter when (like me) you work on more than twenty crates on the same machine.
