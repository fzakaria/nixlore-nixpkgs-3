From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 09:47:49 +0000
Message-ID: <608362.rc5072491204@nixpkgs.nixlore.dev>
In-Reply-To: <608362.rc5072141321@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.rc5072141321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072491204
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix

The tests don't actually run because they need a Kerberos KDC running on localhost as well as `remctld`:
https://github.com/rra/remctl/blob/release/3.18/python/tests/remctl_test.py#L31-L32

Is it common to have stuff like this setup for unit tests?
