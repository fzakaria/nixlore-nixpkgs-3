From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mirrors: add downloads.sourceforge.net
Date: Fri, 15 Jul 2016 08:04:17 +0000
Message-ID: <16976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16976
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downloads.sourceforge.net is the official way to download tarballs from
SourceForge.  However, it is reported as unreliable due to SF's weird
load balancing system.

This commit gives the official mirror utmost priority, and will use
other configured mirrors (which may be temporary) as a fallback only
when the official one can't be reached/download fails/hangs.

References: NixOs/nixpkgs#16900

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16976
base-commit: 0ad8d0b127bfbbb03c61776f4f913cd7a6b93f18
