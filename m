From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: fix compilation on SmartOS/Illumos
Date: Tue, 19 Jan 2016 16:56:39 +0000
Message-ID: <12480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12480
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent illumos includes a linux-incompatible `inotify.h` header, which configure detects: compilation fails.
Also, a newer `dtrace` on SmartOS fails creating the probes ELF linkable object (with `dtrace -G`). Disable for now.

Remove old configure option `--disable-modular-tests`.

If I understood @vcunat correctly, by setting `preConfigure` to `null` this patch should not trigger a mass-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12480
base-commit: e67717bc8d545c593f974163a8a496f5f898b73d
