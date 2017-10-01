From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: Properly wrap Git commands that are implemented in Perl.
Date: Sun, 01 Oct 2017 21:16:26 +0000
Message-ID: <30001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30001
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Git commands are implemented as Perl scripts. Some of these
scripts use Perl modules from CPAN. Without wrapping these programs to
set `GITPERLLIB`, these programs would not be fully functional because
some Perl libraries are found to be missing at runtime.

`git-svn` was one such program. It was already wrapped properly,
provided `svnSupport = true`. Similarly for `git-send-mail`. But this
wrapping did not extend to other commands.

Fixes #29996

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30001
base-commit: 3594c358bdc2d968ea48e9c844a1416859164049
