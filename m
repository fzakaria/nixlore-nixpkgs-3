From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DMD (DRuntime & Phobos) as lib
Date: Sat, 02 Nov 2019 17:52:02 +0000
Message-ID: <72604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72604
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

D has a runtime that is required for many features of the language.  I have a library for a (Haskell) project of mine which is written in D but requires bindings and the DRuntime & Phobos to be linked.

When I build my project on my arch rig I just needed to have DMD (D compiler) installed and cabal would find the needed libs.

I tried running a nix-shell with DMD but cabal still cannot find the DRuntime & Phobos libs.  I think this is because the nixpkgs dmd does not expose them (by default nix hides things).

I think it would make sense for the DRuntime and Phobos to be separate nixpkgs ("dmd-druntime" and "dmd-phobos" because LDC (another D compiler) has different DRuntime & Phobos libs).
Or can the nixpkgs dmd expose the libs?
Or am I just doing everything wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72604
