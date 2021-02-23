From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: warn on GitHub/GitLab ref archives
Date: Tue, 23 Feb 2021 18:29:11 +0000
Message-ID: <32999.c784416448@nixpkgs.nixlore.dev>
In-Reply-To: <32999@nixpkgs.nixlore.dev>
References: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999#issuecomment-784416448
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is totally misleading warning.

1. `fetchurl` of "https://github.com/*/archive/*" keeps the tarball packed while `fetchFromGitHub` does unpack it 
2. as a side effect unpacking to Nix Store erases timestamps on the source files, breaking `$SOURCE_DATE_EPOCH` logic (https://github.com/NixOS/nixpkgs/issues/112595)

I could say that `fetchurl` behaves better in both aspects and should be preferred.
Anyway, `fetchFromGitHub` is not a replacement of `fetchurl`, they are much too different.

---

`.tar.gz` hashes is definitively the issue to solve, probably the non-determinism has to be removed after download such tarballs (like `fetchpatch` removes  non-determinism in `.patch` files downloaded from Github)

Or tarballs may have its own content-aware hashing method in Nix instead of plain `sha256` of blob content.
