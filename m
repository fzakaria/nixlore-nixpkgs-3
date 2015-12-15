From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Tue, 15 Dec 2015 16:23:43 +0000
Message-ID: <8186.c164816607@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-164816607
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie No, because then if you update `rustRegistry`, then most Rust packages that don't have `Cargo.lock` will likely break because `depsSha256` will likely have changed (because `cargo fetch` might have downloaded an updated version of a library dependency).
