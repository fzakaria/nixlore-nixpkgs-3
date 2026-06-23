From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to turn of stripping globally
Date: Tue, 23 Jun 2026 17:53:59 +0000
Message-ID: <22799.c4781987831@nixpkgs.nixlore.dev>
In-Reply-To: <22799@nixpkgs.nixlore.dev>
References: <22799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22799#issuecomment-4781987831
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Answerable now with mechanisms that didn't exist in 2017:
 - Whole-tree, no stripping: overlay stdenv = prev.stdenvAdapters.keepDebugInfo prev.stdenv; (forces a full rebuild).
 - Recommended: separateDebugInfo = true; per package + environment.enableDebugInfo = true; — keeps binaries stripped but ships a debug output gdb picks up from /run/current-system/sw/lib/debug/.build-id.
- Best: set environment.debuginfodServers and gdb/valgrind fetch symbols on demand — no rebuilds, no stripping disabled.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
