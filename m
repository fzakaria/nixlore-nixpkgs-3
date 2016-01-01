From: "linuxfood" <linuxfood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Fri, 01 Jan 2016 21:28:26 +0000
Message-ID: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072
X-GitHub-Login: linuxfood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like some days ago there was a split of the output paths for mariadb that makes it impossible to install or upgrade mariadb as near as I can tell.

This is the commit: https://github.com/NixOS/nixpkgs/commit/e97b63a72729d054c7eb52da4eb7f6b2cb3b3f32

`collision between ‘/nix/store/mkmiziygv2v9hsq14xjs4lyjj12ncgsc-mariadb-10.1.9-lib/bin/mysql_config’ and ‘/nix/store/kbl8fh8mpdmisrhbaarg14v17024mbnq-mariadb-10.1.9/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages`

The suggested fix doesn't work because there's only one package in question.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12072
