From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: fix compilation on SmartOS/Illumos
Date: Tue, 19 Jan 2016 15:31:36 +0000
Message-ID: <12479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12479
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent illumos includes a linux-incompatible `inotify.h` header, which configure detects: compilation fails.
Also, a newer `dtrace` on SmartOS fails creating the probes ELF linkable object (with `dtrace -G`). Disable for now.

Remove old configure option `--disable-modular-tests`.

If I understood @vcunat correctly, this patch should not trigger a mass-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12479
base-commit: 5f767b2580506ee015f59ffb2694d8134f7f9668
