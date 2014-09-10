From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build poppler
Date: Wed, 10 Sep 2014 22:41:00 +0000
Message-ID: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build the `poppler` package, it fails with the following error:
```
$ nix-build -A poppler
...
/tmp/nix-build-poppler-glib-0.26.3.drv-0/poppler-0.26.3/qt4/src/poppler-annotation.cc:26:26: fatal error: QtCore/QRegExp: No such file or directory
 #include <QtCore/QRegExp>
                          ^
compilation terminated.
```
I believe the `poppler` package is expected to build only the glib binding, it should not try to build the qt one.
Every package that depends on `poppler` consequently fails to build. Could you please have a look, or provide me with some hints to fix it ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4029
