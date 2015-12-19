From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] djvu2pdf: make work in nix-shell
Date: Sat, 19 Dec 2015 08:47:49 +0000
Message-ID: <11825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11825
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when run with `nix-shell -p djvu2pdf`, the command `djvu2pdf` fails:

```
[gebner:~] $ nix-shell -p djvu2pdf
[nix-shell] [gebner:~] $ djvu2pdf
Error: /nix/store/rj1ki2fdfvkbhrwww83dml1a5dckjn75-djvu2pdf-0.9.2/bin/djvu2pdf: ddjvu not found. Install djvulibre.
```

This PR adds a wrapper that adds the necessary dependencies to PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11825
base-commit: af6732e5037ef81479f2dfd5e48921b380a80b7a
