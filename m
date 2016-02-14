From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gammu-smsd service
Date: Sun, 14 Feb 2016 18:52:41 +0000
Message-ID: <12998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12998
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a service built on top of gammu utility.
Basically, it stores recieved SMS and take care of interaction with the device.

What works:
- File system backend (storing sms in a plain text)
- Postgresql backend

What doesn't works:
- sqlite and any other DBI-based connections.
  I dig a little into the code and found out that the daemon on `dbi_initialize` function. It seems that something related to driver path is went wrong.

What wasn't implemented:
- ODBC backend
- MySQL backend

All options except `user` and `group` are described in the official manpages (gammurc and gammu-smsdrc). (These two options are here for security reasons.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12998
base-commit: c42b19e95d7f125095f2534491d959a87749e486
