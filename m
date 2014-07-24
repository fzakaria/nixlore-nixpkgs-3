From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] On Darwin, add /bin/ps to path during MySQL build
Date: Thu, 24 Jul 2014 21:22:44 +0000
Message-ID: <3364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3364
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MySQL uses a call to `ps` to figure out some flags for `mysqld_safe`. If it can't find `ps` it ends up generating a `mysqld_safe` script with a syntax error (has an empty conditional).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3364
base-commit: ee8f098c9d5b3aa7726726ba7deb9ddb2f9cdfc4
