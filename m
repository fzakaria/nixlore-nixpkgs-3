From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix cargoSha256 (again)
Date: Sun, 22 Dec 2019 03:24:43 +0000
Message-ID: <76060.c568229555@nixpkgs.nixlore.dev>
In-Reply-To: <76060@nixpkgs.nixlore.dev>
References: <76060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76060#issuecomment-568229555
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did the rustc update cause `cargo vendor` output to change though?
> What's the root cause here?

It looks like Cargo.lock files are no longer excluded.  So only the
packages with dependencies containing Cargo.lock would have changed.

At least, that's what's changed for the one I looked at (rsclock, whose
vendored autocfg now includes Cargo.lock).
