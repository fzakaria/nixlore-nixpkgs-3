From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite-interactive doesn't actually link against readline
Date: Fri, 01 Apr 2016 21:48:47 +0000
Message-ID: <14378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14378
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux $hostname 4.4.6 #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre79453.32b7b00"
## Describe your issue here

sqlite-interactive isn't interactive. I think it needs to conditionally add `--enable-readline` to `configureFlags`.
### Expected result

cursor moves left
### Actual result

^[[D appears
### Steps to reproduce

say sqlite3, type a few letters and use left arrow key

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14378
