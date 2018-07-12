From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to get $buildPhase from a sub-shell of nix-shell
Date: Thu, 12 Jul 2018 06:50:02 +0000
Message-ID: <43405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43405
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to run `eval "$buildPhase"` within (neo)vim, ideally within the neomake plugin https://github.com/neomake/neomake/issues/1594. This would allow to populate the quickfix and click to jump on compilation errors.

After entering a nix-shell, I start vim but then `$buildPhase` is not defined anymore. 
I would like from within vim to launch a shell that runs `eval "$buildPhase"` with $buildPhase identical to the parent nix-shell.
Is any file I could source to setup these values ? I see the values are present in `nix show-derivation ` but not elsewhere.

NB: a solution could be to start a new nix-shell into the shell started from vim. But then I need to pass it the attribute name manually (maybe I can fetch it from some variables within the nix-shell but not sure how). Also it will be slower compared to just evaluating "$buildPhase"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43405
