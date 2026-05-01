From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch guile-config to know where header files are
Date: Fri, 01 May 2026 01:46:15 +0000
Message-ID: <32115.c4357336420@nixpkgs.nixlore.dev>
In-Reply-To: <32115@nixpkgs.nixlore.dev>
References: <32115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32115#issuecomment-4357336420
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved: modern `guile-config` is a thin wrapper around `pkg-config` (it shells out to `pkg-config --cflags/--libs guile-3.0`), and the Guile derivation rewrites the `.pc` file's `includedir` to point at `$dev` (`pkgs/development/interpreters/guile/3.0.nix:146`). Verified that `guile-config compile` returns `-I$dev/include/guile/3.0` correctly. Closing as stale.
