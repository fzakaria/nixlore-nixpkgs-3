From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 18 Dec 2016 20:13:24 +0000
Message-ID: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is it, my final and biggest top-level refactor for 2016!

I've factored things into separate PRs, so this builds on https://github.com/NixOS/nixpkgs/pull/21415 to provide a consistent idiom for bootstrapping which I extend and further utilize for cross compiling, and https://github.com/NixOS/nixpkgs/pull/21414 which cleans up the cross-compiling tests.

It should also eventually subsume https://github.com/NixOS/nixpkgs/pull/21388, but I am still getting things unbroken.

This isn't ready to merge (need to unbreak cross compiling completely) but is ready to review---only uninteresting bug fixes should be left.

----

OP

The first commit introduces a new abstraction for dealing with stdenv bootstrapping. It doesn't really make anything shorter, but at least it enforces a consistent ideom across all of them. This commit  works, but I'd love advice on how to make linux and darwin better utilize it. @copumpkin I'm especially curious about your feedback, and whether this will help with your goal of automatically solving for bootstrapping stages (I hope it will! but not sure).

The second commit is just the bare-bones of what I want cross-compiling to look like. The big ideas are

- To finally take advantage of bootstrapping rather than have all these `*Cross` packages and other hacks: "native dependencies" are actually stage n-1 dependencies  
- Properly distinguish between `host` and `target` in the autotools sense.

I'll probably end up splitting this into two PRs to get the first part merged sooner, but wanted to include the second part for now in order to better motivate the first.

---

Probably closes https://github.com/NixOS/nixpkgs/issues/14965
Takes a big stab at closing https://github.com/NixOS/nixpkgs/issues/10874
I shamelessly stole things from https://github.com/NixOS/nixpkgs/pull/18386 and will steal more!

CC @DavidEGrayson @nbp @shlevy @copumpkin @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21268
base-commit: 0ffe61f98c2bd3271f51edd65dfe240c6b7e9cd8
