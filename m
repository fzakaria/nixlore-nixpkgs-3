From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 16:36:54 +0000
Message-ID: <19973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### nodejs refactoring

The build for nodejs was getting messy. Now that only v4 and v6 is left most could be moved to a generic `nodejs.nix` and `v4.nix` and `v6.nix` apply only minor overwrites respectively.

Furthermore:
- Adds `slim` variations which exclude `npm`. This rids nodejs of a python runtime dependency reducing the closure size considerably 
- Removes shared library includes (as suggested by @vcunat in #19965

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19973
base-commit: 84174c0cb8b9fdc40ef5390ad07c4f1633db38ae
