From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 21:50:26 +0000
Message-ID: <28001.c320790483@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320790483
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive my ignorance, but wouldn't a separate builder with `shellcheck` solve this? It could be used during development, then switched to the `sh -n` one, and it would not influence stdenv in any way. It'd only be a convenience for development work.

1. You hack on your fork of Nixpkgs and use `writeShellScriptBinShellchecked` to, uh, write shell scripts.
2. You're done hacking, and confident that your shell scripts are reasonably free of errors. You now switch your shell script builder to `writeShellScriptBin`.
3. Push, PR, merge, everyone's happy. Because `writeShellScriptBinShellchecked` is never actually called anywhere, `${shellcheck}` is never evaluated and this week's Haskell changes never result in rebuilds.

Or am I missing something?
