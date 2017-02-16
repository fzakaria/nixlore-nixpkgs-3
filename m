From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-1.13.0 man page is called "docker.1.gz.gz"
Date: Thu, 16 Feb 2017 11:23:29 +0000
Message-ID: <22861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22861
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `docker.man` derivation in `master` has all man pages gzipped twice, which means that `man` won't find them:

~~~
$ man docker
/run/current-system/sw/bin/man: warning: /run/current-system/sw/share/man/man1/docker.1.gz.gz: ignoring bogus filename
No manual entry for docker
~~~~

Cc: @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22861
