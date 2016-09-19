From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 03:23:16 +0000
Message-ID: <18755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rewrite of `generate-libreoffice-srcs.sh` in Python. The output of this script is identical to that of its predecessor.

I think the result is easier to follow, and slightly less fragile. It does the variable substitution in a more general way, and relies less on the file's ordering.

It still prints skipped lines (and also line numbers) to stderr to help detect problems, though it doesn't print skipped comments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18755
base-commit: a36ecba2c9cafff23248d58144620f7a678037e3
