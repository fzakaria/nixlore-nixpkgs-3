From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Openssl in coreutils makes *sum programs much faster (RFC)
Date: Sun, 22 Jul 2018 20:08:45 +0000
Message-ID: <43983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43983
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256sum, md5sum,. run much faster. Factor 2x to 4x.

You can evaluate that by comparing the cpu time of your 'time sha256sum bigfile' and 'time openssl sha256 bigfile'.

What do you think? I use these a lot, and I guess that git-annex users too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43983
base-commit: bb3986a5fcb34f4ddb87fe88be44dea9a76283c0
