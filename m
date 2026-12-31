From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 02:54:06 +0000
Message-ID: <582923.rc5105508130@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104618733@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104618733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5105508130
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix

Removed the whole `pytestFlags` block: the marks are now expressed with `disabledTestMarks`, and the worker count/loadscope/timeout flags were not required. The suite passes with the hook's default xdist invocation (and pytest-xdist/pytest-timeout remain in `nativeCheckInputs` because tests use the timeout mark and coverage_integrity plugin).
