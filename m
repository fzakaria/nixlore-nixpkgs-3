From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3 build is broken
Date: Sat, 23 May 2015 20:28:31 +0000
Message-ID: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the i3 test code calls out to git, which
- isn't available since it's not a dep
- doesn't make sense since the build doesn't have access to git info anyway

It seems like the call to git (line 111 of complete-run.pl) has existed since at least 2011 in the i3 codebase, so I don't know why this just crops up now

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7957
