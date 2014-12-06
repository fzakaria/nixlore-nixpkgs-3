From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: make it actually work
Date: Sat, 06 Dec 2014 15:23:02 +0000
Message-ID: <5245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5245
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add "which" dependency, otherwise it builds with lots of "command not found" errors.
- -lgcc_s, otherwise many commands basically fail without pthread_cancel.
- Fix X11 dependencies, otherwise it would be plan9port with none of UI programs working.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5245
base-commit: 041242192ce766aa97fdb97e06767837c0b9aa0a
