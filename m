From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 09:59:51 +0000
Message-ID: <31150.c343725727@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-343725727
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I noticed the same, this is due to another bug in carnix (which I'm fixing now).

We can't guess these dependencies, but carnix collects all it knows about packages in ~/.cargo/nix-cache, a sqlite3 database. You can add dependencies manually there (but before 0.4.5 they were only used when the package was already in the Nix store).
