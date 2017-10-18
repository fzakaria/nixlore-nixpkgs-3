From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 18 Oct 2017 18:14:21 +0000
Message-ID: <18995.c337680788@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-337680788
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If hardening is only enabled by stdenv, then
 * `nix-shell -p gcc` would just bring gcc into scope without hardening, and
 * `nix-shell -A hello` still works as an interactive `nix-build` and enables hardening by default.

AFAICT this would address both usages of `nix-shell`.
