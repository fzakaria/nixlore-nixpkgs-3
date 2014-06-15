From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eval "$buildPhase" return code doesn't reflect buildPhase result
Date: Sun, 15 Jun 2014 05:47:12 +0000
Message-ID: <2943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2943
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` into any Haskell + Cabal project

Configure it with `eval "$configurePhase"`

Then say we're hacking on it and want to rebuild. I often end up doing

`eval "$buildPhase" && ./dist/build/…`

But in this case even if something during the build phase goes wrong, it seems to return a 0 return code anyway. An easy way to replicate would be to make a type-error in the code and then run

`eval "$buildPhase" && echo "Shouldn't see this!"`

Not sure whether I should be filing this under nixpkgs or nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2943
