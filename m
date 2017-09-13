From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appstream-glib: appstream-util not linked correctly
Date: Wed, 13 Sep 2017 20:25:34 +0000
Message-ID: <29326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-build -A appstream-glib
/nix/store/76q2aazr96mijs1546g2hzb97kdhn05q-appstream-glib-0.7.2
$ ldd ./result/bin/appstream-util 
	linux-vdso.so.1 (0x00007fff2d583000)
	libappstream-glib.so.8 => not found
	libglib-2.0.so.0 => not found
	libgdk_pixbuf-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found
	libsoup-2.4.so.1 => not found
	libgio-2.0.so.0 => not found
	libc.so.6 => /nix/store/q0prbrw9n7h2sjqmla8ac32lfyq0w91z-glibc-2.25-49/lib/libc.so.6 (0x00007fa045502000)
	/nix/store/q0prbrw9n7h2sjqmla8ac32lfyq0w91z-glibc-2.25-49/lib/ld-linux-x86-64.so.2 (0x00007fa0458a1000)
```

Possibly caused by meson?

## Technical details

* System: 18.03.git.81c4b85 (Impala)
* Nix version: 1.11.4
* Nixpkgs version: 8d4e37710f0b0a69984347b0c0f830df9dfe0ef6
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29326
