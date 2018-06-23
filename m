From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go package contains 420 MB intermediate build files
Date: Sat, 23 Jun 2018 23:11:26 +0000
Message-ID: <42465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42465
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The 700 MB `go` package seems to contain its intermediate build files (420 MB):

```
--- /nix/store/5r8fh3wwc60gqlmbqxmrv20q7bn05akb-go-1.10.1/share/go
                         /..
  614.7 MiB [##########] /pkg                                                                                                                                                            
```

```
--- /nix/store/5r8fh3wwc60gqlmbqxmrv20q7bn05akb-go-1.10.1/share/go/pkg/obj/go-build
                         /..
   12.6 MiB [##########] /b9                                                                                                                                                             
   11.9 MiB [######### ] /9f
   11.1 MiB [########  ] /2f
   10.7 MiB [########  ] /d2
    6.4 MiB [#####     ] /7d
    6.4 MiB [#####     ] /d6
    6.4 MiB [#####     ] /cb
    5.6 MiB [####      ] /e0
    5.4 MiB [####      ] /3a
    5.2 MiB [####      ] /1c
    4.7 MiB [###       ] /36
    4.6 MiB [###       ] /ea
    4.5 MiB [###       ] /7e
    4.5 MiB [###       ] /eb
    4.4 MiB [###       ] /c7
```

```
--- /nix/store/5r8fh3wwc60gqlmbqxmrv20q7bn05akb-go-1.10.1/share/go/pkg/obj/go-build/b9
                         /..
   10.0 MiB [##########]  b9b511c04e3a5ac516bad37e5d665a2bc720f7a14c23430e3ae63e9dde9c85f8-d
    1.3 MiB [#         ]  b9598a1580e71afb1cd64b760423d89c2fbb2dc57ce3c43baa836398d58befc5-d
```


### Steps to reproduce

Build the `go` package on nixpkgs commit 9db8a27dd9522816f68405688d336a058f5111da:

```
% du -sh $(NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9db8a27.tar.gz nix-build -A go)
721M	/nix/store/5r8fh3wwc60gqlmbqxmrv20q7bn05akb-go-1.10.1

% du -sh $(NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/9db8a27.tar.gz nix-build -A go)/share/go/pkg/obj/go-build
424M	/nix/store/5r8fh3wwc60gqlmbqxmrv20q7bn05akb-go-1.10.1/share/go/pkg/obj/go-build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42465
