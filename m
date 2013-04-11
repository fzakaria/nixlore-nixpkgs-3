From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make useradd -m create ~/.bashrc as file, not as symlink pointing to the store
Date: Thu, 11 Apr 2013 14:25:49 +0000
Message-ID: <459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For /etc/skel/\* files put file contents into user directories rather than
"symlinks". This way users can edit their .bashrc files.

This small patch works fine with the multi-shell-support topic branch found on
my github page which rewrites .bashrc and similar files to source /etc/ files.
Thus users can opt-out or set options - still following system updates.

Signed-off-by: Marc Weber marco-oweber@gmx.de

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459
base-commit: 7f8ecc65ac5d1950bf23147c5096b104c7c13992
