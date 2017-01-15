From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Somewhat saner cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 23:18:57 +0000
Message-ID: <21915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21915
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 
Baby step towards https://github.com/NixOS/nixpkgs/pull/21268. It's not all the niceness, but it breaks (almost) no hashes of the things we test.

Evaluating `release-cross.nix` (which evals nixpkgs over and over again) now takes about 25% longer (me counting in my head). But splicing is only done when cross, so most users will be unaffected. In any event, it should be possible to eventually remove the expensive recursive splicing for cheap flat splicing.

I think other than doc, I've gotten everything relevant from the original PR taken care of.

N.B the first commit message has a bunch of info relevant for the whole PR, more or less.

TODO:
 - [ ] Add manual section. Most of what follows  

###### Things done

http://hydra.nixos.org/jobset/nixpkgs/sonarpulse-cross-tepid, c.f. http://hydra.nixos.org/jobset/nixpkgs/sonarpulse-cross-compare

CC @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21915
base-commit: f72eeae515869acade4a676c4ca0810ccfc74202
