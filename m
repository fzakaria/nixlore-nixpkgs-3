From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notmuch: patch source to use full path of gpg2
Date: Mon, 22 Apr 2013 21:34:37 +0000
Message-ID: <482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gets rid of the dependency on the old gnupg1. and enables decryption
even if the gpg binary is not in the users environment.

warning: i don't know whether the switch from gnupg1 to gnupg
introduces any incompatibilities.

if i interpret https://bugzilla.redhat.com/show_bug.cgi?id=555056#c2 correctly, then fedora effectively is using gpg2 to provide gpg as well as gpg2 by now. and we should be safe to do the same. debian on the other hand still keeps gnupg1 as a dependency of gmime.

any thoughts on this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482
base-commit: 7b9fc733ddd5763a3f9d88a66039d6c9b5081479
