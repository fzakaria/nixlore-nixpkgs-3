From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia: darwin compatibility
Date: Sun, 13 Mar 2016 08:23:09 +0000
Message-ID: <13880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13880
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- Built on platform: OSX
- Ran the full julia test suite
- Basic usage in a jupyter notebook with the ijulia kernel
###### More

Along with PR #13879, these patches let julia build and run on
darwin. Using an llvm with shared library support is an idea adopted from
a @pikajude comment here https://github.com/NixOS/nixpkgs/issues/10864

The libgit2 change is mechanical to pull in iconv on darwin.

The frameworks are referenced by julia's build system.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13880
base-commit: 2d01e94f2e772c7ed587b188cf98369526b409fa
