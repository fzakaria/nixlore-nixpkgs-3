From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Tue, 06 Oct 2015 11:03:19 +0000
Message-ID: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the recent upgrade to jupyter (ipython 4), `ipython` fails on darwin due to missing packages which it tries to fetch during build. I've added these two pypi packages (`appnope` and `gnureadline`), and made ipython depend on them when `stdenv.isDarwin`. I've tested this locally, and it now works on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10250
base-commit: c1e6e97f6b403a95946a900799db691931ce0a96
