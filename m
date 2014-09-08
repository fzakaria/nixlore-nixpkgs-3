From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: update to 2.20 (does not build yet)
Date: Mon, 08 Sep 2014 20:09:27 +0000
Message-ID: <4005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4005
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting "Error: CFI instruction used without previous .cfi_startproc"
in gconv_conf.c.

I skimmed release notes and found no nix-related stuff. Done this:
- drop patches included in release and make ld.so.preload apply,
- move out of the 2.19 directory as only one version is used
  and the renaming tends to cause merge problems,
- don't set 2.19 / 2.20 version on hurd as it was likely wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4005
base-commit: e4e39f26baf47de7aec1577a6c7c2fcc6f4e2b7d
