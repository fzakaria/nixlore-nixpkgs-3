From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-users-groups.pl: Use UTF-8 instead of latin1.
Date: Sat, 08 Nov 2014 16:31:35 +0000
Message-ID: <4896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4896
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl seems to write the file in latin1 independent of the actual input
encoding.  This can corrupt the `description` field of `/etc/passwd`.  By
setting `binmode` to `:utf8` Perl can be forced to write UTF-8.  Ideally
the program would simply read/write the fields by value without any
changes in encoding.  However, assuming/enforcing UTF-8 is a lot better
than using an obsolete coding like latin1.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4896
base-commit: 8c7d6b8f4ccaa2aa0a6bec8759be56c68d78a485
