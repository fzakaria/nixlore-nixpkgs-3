From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchhg: add option to fetch hg subrepos
Date: Tue, 07 Apr 2015 10:46:20 +0000
Message-ID: <7235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7235
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes made here to the actual fetchhg derivation are straightforward enough.

The nix-prefetch-hg script however uses positional arguments, so I didn't quite know how is best to expose this option. Another positional argument would be another step towards madness. Rewriting the argument parsing to be more like nix-prefetch-git is outside the scope of that I need to do an the moment. So I've just exposed it as an environment variable here.

I'm also wondering if I'm doing this the right way so as to minimize everyone's need for rebuilding. Perhaps someone can advise me there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7235
base-commit: c9944694e55ed7e264040c9b529744e6bbe1b65a
