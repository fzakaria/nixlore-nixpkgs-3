From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Working with Coq
Date: Sun, 28 Sep 2014 13:24:10 +0000
Message-ID: <4305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4305
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coq is a programming language & compiler. Third-party libraries are usually installed at a fixed location; which cannot work under Nix. Since version 8.4, the environment variable $COQPATH can be used to tell coq in which directories it should look for libraries.

This set of patches takes advantage of this feature to ease the packaging and use of third-party coq libraries. A hook populates the $COQPATH variable; it expects libraries to be installed in `…/lib/coq/${coq-version}/user-contrib/`.

As examples (and useful packages), there are derivations for three libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4305
base-commit: 63280c511effbe1c7d6892304242aa094dc56bae
