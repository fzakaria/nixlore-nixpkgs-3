From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix default.nix is garbage collected
Date: Thu, 01 Mar 2018 21:29:21 +0000
Message-ID: <36190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36190
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `callCabal2nix`, the resulting derivation has no gc link to the IFD'd `default.nix`. I think this should be added as a build time dependency so that `cabal2nix` doesn't get collected, and so you don't have to repeatedly wait for the derivation to be built. It's minor, but enough to be annoying.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36190
