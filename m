From: "pakanek" <pakanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mousepad segfault
Date: Wed, 16 Jul 2014 05:39:47 +0000
Message-ID: <3296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3296
X-GitHub-Login: pakanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mousepad (xfce text editor) is killed by segfault. There is note about segfault because of gtksourceview in mousepad.nix.

```
$ mousepad --version
Mousepad 0.3.0
...
$ strace mousepad
...
stat("/home/mirpa/.nix-profile/share/gtksourceview-2.0/styles", 0x7fff13763380) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/mirpa/.nix-profile/share/gtksourceview-2.0/styles", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/var/nix/profiles/default/share/gtksourceview-2.0/styles", 0x7fff13763380) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/var/nix/profiles/default/share/gtksourceview-2.0/styles", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/current-system/sw/share/gtksourceview-2.0/styles", 0x7fff13763380) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/share/gtksourceview-2.0/styles", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/mirpa/.local/share/gtksourceview-2.0/language-specs", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/mirpa/.gnome2/gtksourceview-1.0/language-specs", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/mirpa/.nix-profile/share/gtksourceview-2.0/language-specs", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/var/nix/profiles/default/share/gtksourceview-2.0/language-specs", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/share/gtksourceview-2.0/language-specs", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0} ---
+++ killed by SIGSEGV +++

$ nix-env -qas gtksourceview                                                                                                                              
-PS  gtksourceview-2.9.9
--S  gtksourceview-3.10.1
$ nix-env -qas mousepad
-PS  mousepad-0.3.0
$ ls /nix/store/ | grep 'mousepad-0.3.0$'
qvcbxwimyaql5dw7x4x7di4f7fyp9d9y-mousepad-0.3.0
x8wgbyd9h5nsnjw273xswr7yp44x75yv-mousepad-0.3.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3296
