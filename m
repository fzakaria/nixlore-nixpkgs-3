From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.graphviz: hardcode path to graphviz's bin/
Date: Sun, 23 Dec 2018 17:00:10 +0000
Message-ID: <52523.c449650198@nixpkgs.nixlore.dev>
In-Reply-To: <52523@nixpkgs.nixlore.dev>
References: <52523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52523#issuecomment-449650198
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently struggling to convert this into a patch:
```
applying patch /nix/store/9yg7gz84qpml0yial4797arc79xxgks1-hardcode-graphviz-path.patch
patching file graphviz/backend.py
Hunk #1 FAILED at 114 (different line endings).
Hunk #2 FAILED at 217 (different line endings).
2 out of 2 hunks FAILED -- saving rejects to file graphviz/backend.py.rej
patching file tests/test_backend.py
Hunk #1 FAILED at 47 (different line endings).
Hunk #2 FAILED at 85 (different line endings).
Hunk #3 FAILED at 94 (different line endings).
Hunk #4 FAILED at 143 (different line endings).
Hunk #5 FAILED at 166 (different line endings).
Hunk #6 FAILED at 176 (different line endings).
Hunk #7 FAILED at 196 (different line endings).
Hunk #8 FAILED at 211 (different line endings).
8 out of 8 hunks FAILED -- saving rejects to file tests/test_backend.py.rej
```
Does someone have an idea how to solve this? Apllying `unix2dos` to the patch file does not help. I also tried fiddling around with git's `core.autocrlf` but to no avail. This is the patch I used: https://gist.github.com/dotlambda/2f7882f80f6fcc3b55fc633b879e81ee
