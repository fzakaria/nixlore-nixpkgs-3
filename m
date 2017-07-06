From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p qt5.qtbase drops files into my current directory
Date: Thu, 06 Jul 2017 14:59:37 +0000
Message-ID: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-shell -p qt5.qtbase` the first time works.

Running it again produces `mkdir: cannot create directory ‘/path/to/pwd/__nix_qt5__/bin’: File exists`.

And indeed the first invocation created:

```
$ find __nix_qt5__/
__nix_qt5__/
__nix_qt5__/lib
__nix_qt5__/bin
__nix_qt5__/bin/qt.conf
__nix_qt5__/bin/qmake
__nix_qt5__/share
__nix_qt5__/mkspecs
__nix_qt5__/nix-support
__nix_qt5__/nix-support/qt-inputs
__nix_qt5__/include
```

Is this expected? I thought nix-shell by itself should never put stuff into my current dir. Am I wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27174
