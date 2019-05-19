From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Sun, 19 May 2019 08:10:48 +0000
Message-ID: <60668.c493736428@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-493736428
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may be related: I also see different hashes on NixOS 19.03 vs. stable. I use the `master` branch, but when CI builds the derivation on 19.03, the hashes do not match. If I build on NixOS 19.03 with `buildRustPackage` from master, the hashes do match.

This is quite annoying, because it makes it impossible to have package sets that work on NixOS stable and unstable without using rustPlatform from a nixpkgs newer than 19.03. I'll try to revert  #57017 and see if I get the same hashes on 19.03 and master.
