From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set CMAKE_CROSSCOMPILING and CMAKE_SYSTEM_NAME when cross compiling with cmake
Date: Wed, 03 May 2017 09:26:50 +0000
Message-ID: <25477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25477
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`CMAKE_CROSSCOMPILING` is not set when a cross compile is in progress.

https://cmake.org/cmake/help/v3.0/variable/CMAKE_CROSSCOMPILING.html

This is necessary for several packages, such as LLVM, to cross compile correctly.

When `buildPlatform != hostPlatform` the additional cmake argument `-DCMAKE_CROSSCOMPILING=True` should be used

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25477
