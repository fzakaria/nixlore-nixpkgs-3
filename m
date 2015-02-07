From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvpx: refactor and add git version
Date: Sat, 07 Feb 2015 11:47:36 +0000
Message-ID: <6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6213
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refactored and add git version

Currently a couple of the optionals are not actually optional, but are implemented as such in case upstream makes changes.
- See `spatialResamplingSupport` & `examplesSupport`

As it stands it was a challenge to get libvpx to build on Linux, so I have no clue if this will build on Cygwin or Darwin, I am not familiar with either platform so changes to `crossAttrs` might be need.
- Darwin targets also include darwin version in the target string

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6213
base-commit: 12834a8500619b247a52594ea94b0a1a423ad6d9
