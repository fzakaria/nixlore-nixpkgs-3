From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bosatsu
Date: Wed, 07 Aug 2019 16:12:08 +0000
Message-ID: <66281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66281
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Bosatsu is a simple, non-turing complete language designed for configuration, queries and scripting.

Here is a working Bosatsu program to solve the first Project Euler problem:
```
package Euler/One

# see:
# https://projecteuler.net/problem=1
# Find the sum of all the multiples of 3 or 5 below 1000.

operator == = eq_Int
operator % = mod_Int

def operator ||(x, y):
  True if x else y

def keep(i):
  (i % 3 == 0) || (i % 5 == 0)

def sum(as): as.foldLeft(0, add)

# >>> sum(i for i in xrange(1000) if keep_fn(i))
# 233168
computed = [i for i in range(1000) if keep(i)].sum

test = Assertion(computed == 233168, "expected 233168")
```

**Metadata**

* homepage URL: https://github.com/johnynek/bosatsu
* source URL: https://github.com/johnynek/bosatsu
* license: Apache License Version 2.0
* platforms: Unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66281
