From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsync2: move libgcrypt to propagatedBuildInputs
Date: Tue, 22 Dec 2026 12:18:11 +0000
Message-ID: <604337.r6459679059@nixpkgs.nixlore.dev>
In-Reply-To: <604337@nixpkgs.nixlore.dev>
References: <604337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604337#pullrequestreview-6459679059
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only `zshash.h` requires gcrypt. However, the cmake file contains this:
```cmake
# we used to ship a minimal, zlib-licensed hash lib as part of zsync2
# now, we use a system provided crypto library for this purpose
pkg_check_modules(libgcrypt REQUIRED IMPORTED_TARGET libgcrypt)
```

This change makes sense, it is impossible to depend on `zsync2` without also depending on gcrypt.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
