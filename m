From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 09:18:33 +0000
Message-ID: <66762.c522485866@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522485866
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c well yeah, you are right - we can't strip glibc that easy. But current implementation will cause package rebuilds in `python3Minimal.withPackages (p: with p; [ cryptography ])` - we can rebuild Musl packages as well here.

> What is the likely use case where Nixpkgs is used, Python3 is used but glibc is not used at all?

Some docker/container stuff. Personally, I don't have a glibc-free usecase.

@flokli does it makes sense to patch `.withPackages` in such way, that `${python3}` dep is replaced with `${python3Minimal}` one? In that case we can use binary cache for py packages (instead of rebuilding for python3Minimal)
