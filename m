From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darcs is broken on master
Date: Thu, 31 May 2018 10:26:45 +0000
Message-ID: <41306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41306
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Missing dependency: `graphviz >=2999.18.1 && <2999.20`

Jailbreaking darcs leads to
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package graphviz (graphviz-2999.20.0.2-JOtutOW3cVZKoS3BCpJuAB) requires temporary-1.2.1.1-9BOgWDdFKJ63zHv30zIEQK
      package darcs (darcs-2.14.0) requires temporary-1.2.1.1-9NvLhs3zcHhBObXNI86Qp9
```
### Steps to reproduce
`nix-build '<nixpkgs>' -A darcs`

## Technical details
nixpkgs rev 288ce0cb845c03fafa1f3c673440e9922f22131a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41306
