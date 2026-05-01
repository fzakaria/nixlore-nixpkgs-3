From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnuplot: mistting lua/tikz terminal
Date: Fri, 01 May 2026 01:29:00 +0000
Message-ID: <32941.c4357283299@nixpkgs.nixlore.dev>
In-Reply-To: <32941@nixpkgs.nixlore.dev>
References: <32941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32941#issuecomment-4357283299
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua/tikz terminal is available by overriding the package:

```nix
(gnuplot.override { withLua = true; withTeXLive = true; })
```

`withLua` adds `lua` to `buildInputs` (enabling the `lua` terminal that `tikz` builds on), and `withTeXLive` installs the TikZ style files under `share/texmf/tex/latex/gnuplot`. See `pkgs/by-name/gn/gnuplot/package.nix`. The `withLua` option has been present since 2014 (predates this issue), so it was always opt-in rather than missing.

The `gnuplot_full` attribute proposed in #32957 was closed without merging and no equivalent convenience attribute has landed since.
