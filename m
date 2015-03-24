From: "ecraven" <ecraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql: adding option to create databases and users
Date: Tue, 24 Mar 2015 07:59:33 +0000
Message-ID: <6963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6963
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option databases = [ { name = "mydb", users = [ { username = "myuser"; password = "mysecret"; } ]; } ]; to mysql, which runs mysqladmin create mydb (if the database doesn't exist, if it does exist nothing happens), and then runs mysql to grant access to that db for the given credentials. It only ensures these exist, it never removes or deletes anything.
This is meant to ensure that a certain database and user exist, in contrast to initialDatabases it runs every time mysql is started, not just on first installation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6963
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
