From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Fix and improve MinGW-w64 cross-builds
Date: Tue, 04 Mar 2014 02:26:38 +0000
Message-ID: <1876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1876
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates MinGW-w64 to the latest upstream version and also cross-builds for 32bit using MinGW-w64, because MinGW(32) doesn't seem to be maintained anymore. Also, it makes things way more consistent because we simply rely on one CRT for both 32/64 builds.

I have set up a jobset on my Hydra to check whether this breaks any non-cross-builds:

https://headcounter.org/hydra/jobset/aszlig/mingw-w64

The additional failures in 2032 are because of failed hash checks.

Any comments/suggestions before merging?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1876
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
