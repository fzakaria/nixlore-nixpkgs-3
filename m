From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: This application failed to start because no Qt platform plugin could be initialized.
Date: Wed, 24 Jul 2019 22:08:34 +0000
Message-ID: <64984.c514817991@nixpkgs.nixlore.dev>
In-Reply-To: <64984@nixpkgs.nixlore.dev>
References: <64984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64984#issuecomment-514817991
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to git bisect, the first bad commit is f79fd2e826dd95b3b64839d3e0bec8ae1dfab17e

This implies that somewhere within that commit the PyQt build changed such that the Qtml module is no longer being built.

```
git bisect start
# bad: [ef6f912245bffbaf4307c1dfbfba329beb7ec47d] sauce-connect: 4.5.1 -> 4.5.3
git bisect bad ef6f912245bffbaf4307c1dfbfba329beb7ec47d
# good: [a55c726f6bae75fca36c1690db9b9cf82deb2cb6] nodePackages.scuttlebot -> nodePackages.ssb-server, updated nodePackages_10_x
git bisect good a55c726f6bae75fca36c1690db9b9cf82deb2cb6
# bad: [a28a9ac156b921f394882be3c282e906f4662af5] Merge master into staging-next
git bisect bad a28a9ac156b921f394882be3c282e906f4662af5
# good: [800da69c8a5eae83bceee98af0c09e1b3440b3bf] Merge pull request #64551 from jonringer/update-pyproj
git bisect good 800da69c8a5eae83bceee98af0c09e1b3440b3bf
# bad: [aa46fdce807fa9251c996ac0ad719079810a206d] Merge pull request #64295 from worldofpeace/libgdata
git bisect bad aa46fdce807fa9251c996ac0ad719079810a206d
# good: [bea56ef8ba568d593cd8e8ffd4962c2358732bf4] gimp: remove cf-private
git bisect good bea56ef8ba568d593cd8e8ffd4962c2358732bf4
# good: [42705e70a7ed2bced9593d08fe07a99d81408cdb] lldb: fix darwin sandboxed build
git bisect good 42705e70a7ed2bced9593d08fe07a99d81408cdb
# good: [971c341ccbe45d8fe69442d79f515d0cd266cb3e] libxkbcommon: 0.8.0 -> 0.8.4
git bisect good 971c341ccbe45d8fe69442d79f515d0cd266cb3e
# bad: [3adc9d04870605ca20969a98fe820535fc7a88a5] doc/languages-frameworks/qt.xml: Update for wrapQtAppsHook
git bisect bad 3adc9d04870605ca20969a98fe820535fc7a88a5
# bad: [51d78034a1db78f8ce0ea3ba6fa20be590ed0ca2] wrapQtAppsHook: Remove ad hoc Qt wrappers
git bisect bad 51d78034a1db78f8ce0ea3ba6fa20be590ed0ca2
# bad: [f79fd2e826dd95b3b64839d3e0bec8ae1dfab17e] wrapQtAppsHook: wrap Qt applications for runtime dependencies
git bisect bad f79fd2e826dd95b3b64839d3e0bec8ae1dfab17e
# first bad commit: [f79fd2e826dd95b3b64839d3e0bec8ae1dfab17e] wrapQtAppsHook: wrap Qt applications for runtime dependencies
```
