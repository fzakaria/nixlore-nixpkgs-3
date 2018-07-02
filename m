From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Idris packages clean ups and updates
Date: Mon, 02 Jul 2018 12:04:30 +0000
Message-ID: <42861.c401782309@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861#issuecomment-401782309
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cnd Indeed, @brainrape did an amazing job at packaging lots of them in 23ee7c9d8d510a781c9796d392e968537d254883

@mpickering It's not necessary (and there's the `includePreludeBase` option for when you don't need them, this is used for builtin packages), but the chance of anybody installing an Idris without those is pretty slim. Also, prelude and base are in a normal idris session the only packages loaded by default, which would be reflected by this change.

I just evaluated this: All packages depend on `prelude`. There are however 13 packages that don't depend on `base` (namely bytes, canvas, console, dom, free, hrtime, html, idrisscript, mapping, setoids, tparsec, webgl, xhr). But I still think it's okay to have it as a default dependency, the only influence this will have is a bit more closure size if somebody happens to not use `base` (which is included in the `idris` top level attribute anyways, which I think most Idris programmers will have installed). The advantage is not having to specify base for almost all packages.
