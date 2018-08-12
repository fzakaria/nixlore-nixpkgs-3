From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Sun, 12 Aug 2018 17:00:00 +0000
Message-ID: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256sum, md5sum,. run much faster. Factor 2x to 4x.

You can evaluate that by comparing the cpu time of your 'time sha256sum bigfile' and 'time openssl sha256 bigfile'.

I tried this PR in https://github.com/NixOS/nixpkgs/pull/43983 not noticing that it altered stdenv.

I modified stdenv allowedRequisites so it is allowed in linux & darwin stdenv; @edolstra said that openssl for coreutils does not rise the stdenv size too much.

The other solution is to add a new coreutils-with-openssl that is referenced in NixOS but not in stdenv, so the user always calls the fast *sum versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44937
base-commit: 98df4f635136e63644cb0ab646b55d60cbb444a4
