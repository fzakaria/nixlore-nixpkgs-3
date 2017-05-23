From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We have too many wine editions
Date: Tue, 23 May 2017 23:25:57 +0000
Message-ID: <26041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26041
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Disclosure: I need a configuration which is not built on Hydra (full+staging) so I have an interest in seeing it supported.

Currently we have:

1. wineMinimal
2. wine
3. wineFull
4. wineStable
5. wineUnstable
6. wineStaging

`wineMinimal`, `wine` and `wineFull` differ in supported features while `wineStable`, `wineUnstable` and `wineStaging` use `wine` feature set while following different release branches. This seems both excessive and not covering enough:

1. People who want to have the latest and greatest features run `wineStaging`. `wine` resolves to the stable channel by default. Is `wineUnstable` actually used much?
2. People who try to run various applications may just run `wineFull` to avoid thinking about what's supported (for example we only have `gtkSupport` and `gstreamerSupport` in `wineFull` while the former is needed for GTK theming (yay, Windows apps are no longer ugly!) and latter is wanted for [a range of games](https://bugs.winehq.org/show_bug.cgi?id=9127)). Default `wine` is a middle ground. What case is covered by `wineMinimal`?

IMHO we should just make `wine = wineFull` and drop current `wine` and `wineMinimal`. I don't think `wine`'s closure size is of such a big importance to split it into three different feature sets because in my mind it belongs (subjectively) to "big desktop apps". I'd also stop building `wineUnstable` but I'm less keen on that. This way we'll just have full-featured `wineStable`, maybe `wineUnstable` and `wineStaging` (that's what I'm interested in personally) built on Hydra; it's both less things to build and covers new cases.

To point it out again it's very subjective, so let's discuss this.

cc @bendlas @avnik @FRidh

Closure sizes (staging for no particular reason):
1. `wineMinimal.override { wineRelease = "staging"; }` 668M
2. `wine.override { wineRelease = "staging"; }`: 945M
3. `wineFull.override { wineRelease = "staging"; }`: 1.3G

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 9ab21a88b2ecd02c53fe2d8cdcbf864c737d90bf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26041
