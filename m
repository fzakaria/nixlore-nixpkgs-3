From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debootstrap: setup fail with jessie (systemd related)
Date: Tue, 26 May 2015 06:39:22 +0000
Message-ID: <8000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8000
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`debootstrap jessie ./jessie-chroot` fails while setting up its dependencies.
The most likely source seems to be a systemd issue with /dev/urandom: https://gist.github.com/bendlas/d59bf45d879298aa1bd2#file-debootstrap-log-L920-L924

`debootstrap wheezy ./wheezy-chroot` works as expected.

EDIT: Tested on https://github.com/NixOS/nixpkgs-channels/commit/f93a8ee1105f4cc3770ce339a8c1a4acea3b2fb6 + a couple of unrelated, local commits

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8000
