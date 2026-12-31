From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 02:54:07 +0000
Message-ID: <582923.rc5105508217@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104621089@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104621089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5105508217
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix

Kept `coverage`: `tests/conftest.py` loads `tests.coverage_integrity` unconditionally via `pytest_plugins`, and that module imports `coverage` even on non-coverage runs, so pytest fails during configuration without it. I added a comment above it. `ruff` was removed.
