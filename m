From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb: duplicating binary files in client and server packages
Date: Mon, 24 Jun 2019 08:50:39 +0000
Message-ID: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/commit/1db3a91bab24e2e6ec3fa78de5be8b6c938cb0c0#commitcomment-34044268
mysql_upgrade requires availability of mysqlcheck, which is in the package mariadb.client
In other operating systems they are separated - mysql_upgrade -> mariadb.server, mysqlcheck -> mariadb.client. And when the server is installed the client is automatically installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63723
