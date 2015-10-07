From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-shell -p qt5.base" fails on 2nd run
Date: Wed, 07 Oct 2015 15:20:34 +0000
Message-ID: <10273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10273
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... due to left-over files created the first run:

```
$ mkdir /tmp/test
$ cd /tmp/test
$ nix-shell -p qt5.base
qmake: File exists
[nix-shell:/tmp/test]$ tree -L 2
.
└── qmake-shell
    ├── bin
    ├── include
    ├── lib
    ├── mkspecs
    ├── nix-support
    └── share

7 directories, 0 files
[nix-shell:/tmp/test]$ exit
$ nix-shell -p qt5.base
cp: cannot create regular file ‘/tmp/test/qmake-shell/bin/qmake’: Permission denied
$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10273
