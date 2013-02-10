From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: GHC 7.6 gets nulled out "Haskell Platform"
Date: Sun, 10 Feb 2013 18:48:05 +0000
Message-ID: <309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when I try to install GHC 7.6 together with the platform, I silently get nothing. Why couldn't it install the versions that are expected to be in the next platform? Or barring that, an error rather than silence.

To be more concrete: The problem is that in top-level/haskell-defaults.nix, ghcHEADPrefs nulls out haskellPlatform, and packages_ghc762 uses ghcHEADPrefs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309
