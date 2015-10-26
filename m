From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] indicator libraries: init at 12.10
Date: Mon, 26 Oct 2015 18:15:21 +0000
Message-ID: <10629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10629
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indicator libraries for GTK2 and GTK3.

The bindings for Mono do not work yet because of some issues with Perl in
gtk-sharp-2 and an Unhandled Exception caused by building with multiple cores:
https://aur.archlinux.org/packages/libindicate-sharp/#comment-290385

Some packages have TODOs for the indicator libraries,
since it is an optional dependency for most packages.
These packages have not been updated by this commit.

Besides the Mono bindings, there is still one open issue. For the packages that use autoconf a warning is given that automake-11.1 and aclocal-11.1 are missing. If the package automake-111x is added to the build inputs it will give a warning about a version mismatch between automake 11.1.5 (the package) and 11.1.6 (automake-111x), telling me to regenerate the files. However regenerating the Makefile will result in many warnings about unsupported syntax, which according to the warning were likely to be GNU extensions. Since the initial warnings are about executables that are not actually used, I chose to ignore them for now, instead of potentially breaking stuff by regenerating the Makefiles.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10629
base-commit: 7f7d9eaadb120e376255edbd0ff040d41c5913ed
