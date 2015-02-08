From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add io.js
Date: Sun, 08 Feb 2015 17:45:39 +0000
Message-ID: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://iojs.org/

I copied a bit `nodejs/default.nix` to make the io.js derivation, though It's my first "real" package and I don't know how to handle eventual shared dependencies, and I removed Darwin specific stuff since I have no Mac to try it.

I successfully built io.js both stable and nightly with this derivation on NixOS.

Also since io.js is Node.js compatible, there's maybe more to do, for example allow to build npm packages with io.js instead of Node.js (not sure this is possible actually, maybe something like `nodePackages.override { nodejs = iojs }` could work?).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6234
base-commit: 1aed33f68b055180d0d52ff04699b0ca0ab05257
