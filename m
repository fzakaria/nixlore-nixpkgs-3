From: "boris-the-cat-1" <boris-the-cat-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-generate: git default feature, devendoring
Date: Fri, 18 Dec 2026 16:12:13 +0000
Message-ID: <604273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604273
X-GitHub-Login: boris-the-cat-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in cargo-generate v.0.25.0 the git functionality was moved into a default feature.
for devendoring reasons the package currently does not build default features.

the current buildInputs are not needed when built without the git feature.
overriding cargoBuildFeatures is affected by #537108 and requires additional buildInputs (aws-lc).


I'm happy to produce a PR, but I would like some input on what the preferred direction is:
- no default features, no buidInputs, more involved overrides
- removing buildNoDefaultFeatures and adding required buildInputs
- adding a flag to avoid unnecessary dependencies, default to either with or without git

# Maintainers:
@turboMaCk @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604273
