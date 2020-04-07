From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: type_traits not found
Date: Tue, 07 Apr 2020 04:47:41 +0000
Message-ID: <84552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84552
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the hopes that someone possibly running into this issue _maybe_ being able to find something; I'm leaving a note here (most google results are about reinstalling stuff and don't drill into the underlying issue):

If you're trying to parse qt headers with clang similar to:
```
NIX_DEBUG=1 clang -xc++ -std=c++11 -stdlib=libc++ -nostdinc++ -I $(nix-build --no-out-link '<nixpkgs>' -A llvmPackages.libcxx)/include/c++/v1/ -I qtheaders/include/ -fsyntax-only qtheaders/include/QtWidgets/QPushButton -v
```
If you get errors like
```
qtheaders/include/QtCore/qglobal.h:45:12: fatal error: 'type_traits' file not found
```
-- the reason is because you dont have the `libcxx` includes in your search path (which `type_traits`[1] is a part of, and not `type_traits.h` which is in `includes/llvm/Support`).

This I have half kludged in with the above command (there's probably a more direct fix for this) via https://libcxx.llvm.org/docs/UsingLibcxx.html

[1] https://en.cppreference.com/w/cpp/header/type_traits

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84552
