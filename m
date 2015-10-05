From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell-widgets doesn't build
Date: Mon, 05 Oct 2015 21:16:28 +0000
Message-ID: <10245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10245
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log: http://hydra.cryp.to/build/1279625/nixlog/1

Does this error happen when generating the documentation ? If so, can the generation of documentation be turned off ?

It also happens on version 0.2.2.0 (current for unstable channel).
```
nix-instantiate --eval -E '(import <nixpkgs> {}).lib.nixpkgsVersion'
"16.03pre70000.2702f01"
```
Should I report it upstream ?

Also when starting ihaskell it posts:
```
[W 20:31:00.226 NotebookApp] Unrecognized alias: '--kernel=haskell', it will probably have no effect.
[W 20:31:00.266 NotebookApp] ipywidgets package not installed.  Widgets are unavailable.
```
Which suggests that '--kernel=haskell' is not needed, and that in order for ihaskell-widgets to work in ihaskell, ipywidgets must also be added ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10245
