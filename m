From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Do not set DESTDIR in makeFlags
Date: Thu, 01 Aug 2019 11:00:09 +0000
Message-ID: <65718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`DESTDIR`](https://www.gnu.org/software/automake/manual/html_node/DESTDIR.html) is used by some package managers as a poor man’s sandbox, transparent to the package. Setting `DESTDIR=$(out) PREFIX=` in `makeFlags`
will place the files in the correct directory but the program itself will not be aware of the files’ location. For example, if the source code is hardcoding `PREFIX "foo"`, it will try to open `foo` instead of `$out/foo`.

This is usually done when `make install` tries to create a `$(DESTDIR)/var` directory but as described above, it can have a negative side effect.

With `autotools` you can set `installFlags = [ "localstatedir=${placeholder "out"}/var" ];` or `installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];` that should fix most instances of the issue. When the project using hand-written `Makefile`s, you need to check the files to see how to replace them. In the worst case, especially when the paths are hard-coded in the build files, you will need to patch the build files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65718
