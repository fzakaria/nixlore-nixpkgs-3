From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 13:33:39 +0000
Message-ID: <582923.rc5109556095@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104621089@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104621089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5109556095
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix

`tests/conftest.py` always loads `tests.coverage_integrity`, which imports `coverage`. Without the package, pytest errors during startup, so it’s needed in `nativeCheckInputs`.
