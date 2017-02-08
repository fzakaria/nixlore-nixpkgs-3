From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: determinism of the interpreters and bytecode (pyc) files
Date: Wed, 08 Feb 2017 20:37:11 +0000
Message-ID: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bytecode is created during builds of the interpreter and packages. The bytecode records a timestamp, which we cannot set. We could patch the interpreter, but we do want it to use the actual timestamp when used outside of Nix.

A fix for this issue is available in https://github.com/NixOS/nixpkgs/pull/2281 where a `useFakeTime` option is added to the generic builder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22570
