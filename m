From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] PAM: reorganize the way pam_ecryptfs and pam_mount get their password
Date: Sat, 21 Nov 2015 21:11:33 +0000
Message-ID: <11195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11195
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `pam_unix` an additional time rather than switching it from sufficient to required. This fixes a potential security issue for `ecryptfs`/`pam_mount` users as with `pam_deny` gone, if `cfg.unixAuth = False`, then it is possible to login without a password.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11195
base-commit: d748ac851c164b1c76c8221194e7b6252d8fd557
