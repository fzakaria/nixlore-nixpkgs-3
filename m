From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: fix pname to match dist metadata
Date: Sun, 27 Dec 2026 15:55:10 +0000
Message-ID: <608027.c8124343068@nixpkgs.nixlore.dev>
In-Reply-To: <608027@nixpkgs.nixlore.dev>
References: <608027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608027#issuecomment-8124343068
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you also need to move the folder to `betteradbsync`, see [#608011 (comment)](https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8121568795)

That requirement only applies to libraries in `python-packages.nix` / `python3Packages` (the doc says "Attribute names in `python-packages.nix` as well as `pname`s..."), and `better-adb-sync` is a top-level `buildPythonApplication`.

For comparison, #607565 (`gitlint`) also kept its `pkgs/by-name` attribute name and only changed `pname` to `gitlint-core`. Keeping `pkgs.better-adb-sync` also avoids an unnecessary rename/alias (and keeps the existing `adb-sync` removal message in `aliases.nix` consistent).
