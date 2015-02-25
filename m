From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handle Hydra evaluation errors gracefully
Date: Wed, 25 Feb 2015 11:21:24 +0000
Message-ID: <6561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6561
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are two problems that occur if a package fails to evaluate (on purpose):

a) "broken" or "disabled" package is not propagated to reverse dependencies. If a package A depends on package B and B is marked as broken/disabled,
package A will still be evaluate-able and will result in an evaluation error

b) evaluation errors spams the hydra error tab page

---

Proposal to fix b)
- provide high-level `throw` function that prefixes the error message with something that will indicate the error is supposed to happen
- document the function
- make sure Python and meta.broken uses it
- handle such errors in `pkgs/top-level/release-lib.nix` by regexing them out from the output

Previous discussions:
- http://lists.science.uu.nl/pipermail/nix-dev/2015-February/016381.html
- https://github.com/NixOS/nixpkgs/commit/b653e3f6614fbe2664b1fd09d3baf5222b4de7f2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6561
