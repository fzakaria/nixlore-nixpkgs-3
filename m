From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin CF framework shenanigans don't help with python and interpreters
Date: Sat, 09 May 2026 15:30:59 +0000
Message-ID: <31865.c4412875446@nixpkgs.nixlore.dev>
In-Reply-To: <31865@nixpkgs.nixlore.dev>
References: <31865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31865#issuecomment-4412875446
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant as of 2026-05. The original `hupper`/`watchdog` workaround is still in tree:

- `pkgs/development/python-modules/hupper/default.nix` disables `watchdog` on Darwin with a `FIXME` explicitly pointing to this issue.
- `pkgs/development/python-modules/watchdog/default.nix` carries ~20 Darwin-specific test exclusions, several annotated as segfaults.

#12346 was closed as completed in 2025-09 but the dlopen/interpreter case described here is clearly not covered by that fix.
