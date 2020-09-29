From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Tue, 29 Sep 2020 21:09:03 +0000
Message-ID: <43795.c700991083@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-700991083
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have static binaries building on Linux using `pkgsMusl`: https://github.com/srid/neuron/pull/417

However, on macOS `pkgsMusl` is unsupported. So I tried `pkgsStatic`. But this doesn't work (even on Linux):

- It doesn't know about `pkgs.zlib.static` (so we just remove this configure flag?)
- lua fails to build due to linking issues with libreadliine.a; See https://github.com/srid/neuron/pull/417#issuecomment-700973508
- I think I saw some gmp build issues

Does anyone know the actual process for building static Haskell binaries on Linux *and* macOS using nixpkgs?
