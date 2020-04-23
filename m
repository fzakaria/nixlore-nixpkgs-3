From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Thu, 23 Apr 2020 20:33:45 +0000
Message-ID: <76645.c618652512@nixpkgs.nixlore.dev>
In-Reply-To: <76645@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#issuecomment-618652512
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably related to the patch shown in https://github.com/AFLplusplus/AFLplusplus/pull/318. It's not actually the nix cc wrapper as far as I can tell, rather aflplusplus that silently falls back to the clang c compiler. I guess you missed adding the trick for the afl-clang++ compiler.

My test case is simple:
```cpp
#include <new>
#include <iostream>

int main() {
  std::cout << "Hi!\n";
  return 0;
}
```
Compiled with `afl-clang++ test.cpp`, which fails with 'header `<new>` not found'.

FYI: afl-clang-fast++ works correctly
