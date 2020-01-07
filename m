From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lm-math font packaged 4 times
Date: Tue, 07 Jan 2020 17:54:21 +0000
Message-ID: <76923.c571698510@nixpkgs.nixlore.dev>
In-Reply-To: <76923@nixpkgs.nixlore.dev>
References: <76923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76923#issuecomment-571698510
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for texmf one would presumably use the TexLive package, as it has separated `run` and `doc` outputs unlike the other packages. And it auto-updates along with the rest of TexLive.

The only issue with using it as the sole package is that it's not a multiple output derivation so using it in the fonts list looks like
```nix
builtins.elemAt texlive.lm-math.pkgs 0
```
rather than just `texlive.lm-math`.

It shouldn't be that hard to set up TexLive to have attributes usable directly, by setting `outPath` and so forth. Nix doesn't support multiple outputs for fixed-output derivations, so it'd be a bit of a hack.
