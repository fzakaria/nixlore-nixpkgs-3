From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails on cmake & meson on macOS when using shipped bash
Date: Thu, 20 Nov 2025 23:41:10 +0000
Message-ID: <33272.c3560660754@nixpkgs.nixlore.dev>
In-Reply-To: <33272@nixpkgs.nixlore.dev>
References: <33272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33272#issuecomment-3560660754
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce anymore. Looks like `nix-shell` uses Nixpkgs bash instead of macOS bash. Specifically, it checks for $NIX_BUILD_SHELL first, then if that is not set, uses bashInteractive from Nixpkgs, then only using system bash if that fails. See https://github.com/NixOS/nix/blob/d3ff01cb2e4c97be690afa63d11b7ef9ebc9d0e2/src/nix/nix-build/nix-build.cc#L463
