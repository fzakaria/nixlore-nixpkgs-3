From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] zoneminder: Fix locally created database
Date: Mon, 18 Feb 2019 20:13:53 +0000
Message-ID: <56015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56015
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In its current form the database.createLocally flag is broken. Those patches try to fix it.

###### Things done

After fixing types in a previous one, the two here fix:
- mysql user auth: ensure that the mysql and the unix user running zonminder share the same name in order to allow unix socket mysql connection as enforced by the 'ensureUsers' directive
- move the initial db creation and population to the right scope

Only tested locally after recreating /etc/mysql_init file.

Ping @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56015
base-commit: 2ac764de78a1e63009143e2ecd88aa378002190f
