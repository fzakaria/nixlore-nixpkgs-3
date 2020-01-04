From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lm-math font packaged 4 times
Date: Sat, 04 Jan 2020 05:48:34 +0000
Message-ID: <76923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76923
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A grep of `lm-math`:
```
pkgs/data/fonts/lm-math/default.nix:  url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/latinmodern-math-1959.zip";
pkgs/data/fonts/lmodern/lmmath.nix:  url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/lmmath0903otf";
pkgs/tools/typesetting/satysfi/default.nix:  lm-math = fetchzip {
pkgs/tools/typesetting/satysfi/default.nix:    url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/latinmodern-math-1959.zip";
pkgs/tools/typesetting/satysfi/default.nix:      cp -r ${lm-math}/otf/latinmodern-math.otf lib-satysfi/dist/fonts/
pkgs/tools/typesetting/tex/texlive/fixedHashes.nix:"lm-math-1.959"="j995x0y357lac8mn1kzn9v8p3v995bz7";
```

The latest version is 1.959 per http://www.gust.org.pl/projects/e-foundry/lm-math/download.

I'd say that the texlive and fonts/lm-math versions can stay as they have different paths (`fonts/opentype/public/lm-math/latinmodern-math.otf` vs `share/fonts/opentype/latinmodern-math.otf`), although ideally just the texlive version would stay, but the others are not helping anything at all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76923
