From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-initrd: store all files with root as owner
Date: Mon, 28 Dec 2015 09:14:03 +0000
Message-ID: <11998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11998
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was initially done as a fix to a certain kernel which wouldn't boot the other way. Later it was discovered that the kernel had `fs.protected_hardlinks` and `fs.protected_symlinks` enabled by default (which was reverted), but this fix looks like generally the Right Thing to do (and shouldn't harm).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11998
base-commit: 688ff0c0dcabcdea39b0f8e75cbeb66e368918ec
