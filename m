From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Tue, 06 Aug 2019 21:10:13 +0000
Message-ID: <50286.c518845346@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-518845346
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to alpha2 but since Inkscape recently [improved their CMake files](https://gitlab.com/inkscape/inkscape/commit/8294023227f1ec5d71956ee5e6cd46a4f03b2b93#9a2aa4db38d3115ed60da621e012c0efc0172aae_59_60), the `RPATH` is broken.

It contains `$ORIGIN/..//nix/store/7gifw2g1qkjvqf7bdkhxxhxzy49980zs-inkscape-1.0-alpha2/lib/inkscape` instead of the previous `$ORIGIN/../lib/inkscape`, or our expected `/nix/store/7gifw2g1qkjvqf7bdkhxxhxzy49980zs-inkscape-1.0-alpha2/lib/inkscape`.

I am trying to figure out if CMake supports something as trivial as Meson’s `join_path` function. At the moment, I am drawing blanks:

https://stackoverflow.com/questions/57382992/joining-paths-in-cmake
