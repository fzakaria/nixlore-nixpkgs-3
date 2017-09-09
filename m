From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] calligra: 2.9.11 -> 3.0.1
Date: Sat, 09 Sep 2017 07:56:18 +0000
Message-ID: <29068.c328261714@nixpkgs.nixlore.dev>
In-Reply-To: <29068@nixpkgs.nixlore.dev>
References: <29068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29068#issuecomment-328261714
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitpick: why did you drop enableParallelBuilding? It must take ages to build without it.

Oops. I forgot to use `mkDerivation` and `lib` instead of `stdenv.mkDerivation` and `stdenv.lib`.
`libsForQt5.callPackage`'s `mkDerivation` has `enableParallelBuilding` set to `true` by default.
