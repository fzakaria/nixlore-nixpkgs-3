From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Move some logic from cross adapter to stdenv proper
Date: Thu, 13 Jul 2017 23:07:43 +0000
Message-ID: <27365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27365
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Eventually the adapter will be removed.  Moved is

 - Name suffix from hostPlatform

 - `configurePlatforms`. To not cause more breakage, the default is currently `[]`, but eventually it will be `[ "build" "host" ]`, as the cross adapter makes it today.

###### Things done

Build Linux stdenv. Leaving OSX building.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27365
base-commit: ea9af6e3bd6aaaf27524ccbe195980887532d67e
