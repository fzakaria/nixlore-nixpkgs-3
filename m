From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lamdu editor packaging
Date: Mon, 05 Feb 2018 11:53:33 +0000
Message-ID: <34620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34620
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I packaged Lamdu and its dependencies (with lots of help from cleverca22 - Michael Bishop) and I'm wondering where I could place the nix expressions into?

2 of the dependencies were libraries built with C/++ so they went under `pkgs/development/libraries`, freetype-gl and AntTweakBar:

https://github.com/NixOS/nixpkgs/pull/34556 and https://github.com/NixOS/nixpkgs/pull/34540

Rest of the dependencies are all Haskell packages:
  - AlgoW https://github.com/lamdu/Algorithm-W-Step-By-Step
  - lamdu-calculus https://github.com/lamdu/lamdu-calculus
  - nodejs-exec https://github.com/lamdu/nodejs-exec
  - graphics-drawingcombinators https://github.com/lamdu/graphics-drawingcombinators
  - bindings-freetype-gl https://github.com/lamdu/bindings-freetype-gl

Lamdu would go under `pkgs/applications/editors/lamdu/default.nix` I assume.
But I do not know where I could add these other packages to the nixpkgs hierarchy since they are Haskell packages and most Haskell packages seem to be automatically generated.

Lamdu has over 1300 stars on GitHub so I think it would be useful to get it packaged: 

https://github.com/lamdu/lamdu

http://www.lamdu.org/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34620
