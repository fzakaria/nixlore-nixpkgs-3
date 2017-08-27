From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glibc: 2.25-49 -> 2.26-75
Date: Sun, 27 Aug 2017 21:03:59 +0000
Message-ID: <28622.patch.9bb67d5c1e54@nixpkgs.nixlore.dev>
In-Reply-To: <28622@nixpkgs.nixlore.dev>
References: <28622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28622/commits/9bb67d5c1e546968fa3d195f0bcad82414243566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security: the NEWS claims a couple more CVEs are fixed than what we
patched, though perhaps nothing critical.

I personally don't find DNS fragmentation attacks that interesting
anymore, as it's just about weaker improvements for cases that choose
not to use DNSSEC.

Largest expected caveat: upstream bumped the minimal supportable kernel
to 3.2.0.  That's the oldest kernel still supported upstream, released
in Jan 2012, but most notably RHEL 6 and derivates still use a heavily
patched 2.6.32 kernel and those systems are still supported and in use
(production support is scheduled to last till the end of 2020!).
---
 .../libraries/glibc/2.25-49.patch.gz           | Bin 89721 -> 0 bytes
 .../libraries/glibc/2.26-75.patch.gz           | Bin 0 -> 289084 bytes
 pkgs/development/libraries/glibc/common.nix    |  17 +++++++----------
 3 files changed, 7 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.25-49.patch.gz
 create mode 100644 pkgs/development/libraries/glibc/2.26-75.patch.gz

[nixlore: this patch is 517071 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.25-49.patch.gz b/pkgs/development/libraries/glibc/2.25-49.patch.gz
diff --git a/pkgs/development/libraries/glibc/2.26-75.patch.gz b/pkgs/development/libraries/glibc/2.26-75.patch.gz
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9bb67d5c1e546968fa3d195f0bcad82414243566.patch
