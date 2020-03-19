From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build npm packages from source?
Date: Thu, 19 Mar 2020 11:00:03 +0000
Message-ID: <82935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82935
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, Nixpkgs installs all dependencies for node.js software by downloading them from NPM. While this is fine for some packages, many NPM packages go through some sort of build step before they are uploaded to NPM, such as transpilation via Babel or TypeScript, "statically linking" into one JavaScript file with Rollup or Webpack, or minifying the JavaScript source (removing comments, renaming variables to one letter, and other space-saving optimizations). Therefore, I think that in many cases NPM tarballs are a lot closer to a binary release than a source distribution.

If we care about building node-based software 100% from source (and I do mean that "if"—maybe it isn't worth the trouble), then we need some way to replicate those build processes ourselves. Presumably this means writing nix derivations for a lot of NPM packages, which would be a fair bit of work (note that this wouldn't be necessary for anywhere near *all* NPM packages—I'd say 80-90% of npm tarballs exclusively contain source files).

Sorry if this issue has already been raised elsewhere—I searched Discourse and the issues here, and didn't find anything, but I might have missed something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82935
