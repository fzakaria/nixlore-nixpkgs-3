From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Recommend writing the image with dd
Date: Wed, 23 Mar 2016 02:42:13 +0000
Message-ID: <14139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UNetbootin works by altering the image and placing a boot loader on it. For this reason, it cannot work with UEFI and the installation guides for other distributions (incl. Debian and Fedora) recommend against using it.

Since `dd` writes the image verbatim to the drive, and not just the files, it is not necessary to change the label after using it for UEFI installations.

(I have tested that when written with `dd` to a USB drive, the minimal CD image boots in UEFI mode.)

The only reason I see to mention UNetbootin is that Windows users do not have `dd`. However, I see no reason to keep the other installation method for UEFI.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14139
base-commit: 6f5a71dec80142adea90f88d99e60bde3f566c00
