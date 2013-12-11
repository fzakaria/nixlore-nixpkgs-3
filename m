From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs/gio modules, e.g. in Xfce + LibreOffice
Date: Wed, 11 Dec 2013 14:10:59 +0000
Message-ID: <1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1357
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting _/nix/store/ybnvr2kfcshxmzrxnlap0mkggcljd6ha-libreoffice-4.0.5.2/lib/libreoffice/program/soffice.bin: symbol lookup error: /nix/store/s6h5058hmjphcdr5nn4jlrh12vc9krgb-gvfs-1.18.3/lib/libgvfscommon.so.0: undefined symbol: g_type_add_instance_private_

That's for master and other versions that used to work. The reference can only come from the system environment setting `GIO_EXTRA_MODULES=/nix/store/s6h5058hmjphcdr5nn4jlrh12vc9krgb-gvfs-1.18.3/lib/gio/modules/` which contains so-files linking to that mentioned libgvfscommon.

There might appear more such errors for people running Xfce (1.16 -> 1.18 update is staged in x-updates), but passing system-wide modules to all executables seems a bad thing in the first place (you can't hope the whole nix store should conform to the same ABI).
CC @edolstra 8d8c250

I would personally not set this variable globally, just perhaps create a configurable package with separately built modules that could be supplied individually via standard wrappers. Any thoughts? (Yes, many similar problems recur a lot, but so far I don't know any better solution.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1357
