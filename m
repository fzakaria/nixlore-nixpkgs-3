From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Tue, 10 Sep 2019 14:59:32 +0000
Message-ID: <2146.c529976790@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-529976790
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, `#!/usr/bin/env /nix/store/<hash>/bin/python` would fail in sandboxed builds (out of the box). Ref. [NixOS/nix#1205](https://github.com/NixOS/nix/issues/1205)

Does the sandboxed building execute any of the scripts that goes through the `patchShebangs` function?

Because if not, it would still be able to “build” them, they just wouldn’t run in the sandbox, but unless it’s related to running tests, I don’t see why the builder would run them.
