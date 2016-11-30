From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shadow: fix collision with coreutils (man groups.1.gz)
Date: Wed, 30 Nov 2016 00:02:59 +0000
Message-ID: <20804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20804
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `groups.1.gz` collides with one from coreutils. The code to fix this
was already present in expression, but wrongly assumes that share/man/man1
directory will be copied to `man` output *after* `installPhase`.

It turned out, that man directory is set to `man` output at configure step, so we should
remove file from `man` output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20804
base-commit: 18a3225dace3cde74d60dc0b8840c07a2ded511a
