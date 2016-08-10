From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 08:13:08 +0000
Message-ID: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following example:
```
$ cat benchconcatmap.nix
with (import <nixpkgs/lib>);

flatten (
     concatMap (a:
       concatMap (b:
         concatMap (c:
           concatMap (d:
             [d]
           ) (range 1 40)
         ) (range 1 40)
       ) (range 1 20)
     ) (range 1 8))
```
Previous implementation of concatMap took ~70s and ~400MB of ram
to evaluate on my machine.

Now it takes ~0.5s and ~350MB of ram.

That's a very nice improvement to CPU usage, apprently previous
implementation was O(n^2). I have no idea why Nix takes 350MB of ram
for 244k integers though.

Note: new implementation doesn't flatten the list if it's nested more than once. I think current implementation is more correct and aligned with what one might expect.

cc @edolstra @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17626
base-commit: b57a20b88995cdf773a77ab86d65bf3922cbe105
