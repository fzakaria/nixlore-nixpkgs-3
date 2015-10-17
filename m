From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdb auto-load safe-path should include ${pkgs.gcc}
Date: Sat, 17 Oct 2015 02:13:18 +0000
Message-ID: <10427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10427
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by default, if you are debugging with gdb, stl containers like std::vector can't be pretty-printed using the pretty-printers that ship with gcc, because gdb doesn't know that it can trust things in /nix/store/_gcc_

the safe-path should be configured at compile time or with a wrapper to include this path

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10427
