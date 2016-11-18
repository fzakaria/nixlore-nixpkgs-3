From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose guts for common source filters
Date: Fri, 18 Nov 2016 02:46:12 +0000
Message-ID: <20511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20511
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `builtins.filterSource (name: type: true) (lib.cleanSource ./.)` and you will get an error complaining `"cannot refer to other paths"`. This means that `builtins.filterSource` is not composable. In lieu of a composable `filterSource` function, the common source filters (like `cleanSource` above) need to expose their predicate logic so that we can build more complex filters on top of them by composing predicates instead of filtered source paths.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20511
