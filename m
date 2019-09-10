From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Tue, 10 Sep 2019 14:38:04 +0000
Message-ID: <2146.c529966551@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-529966551
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue on macOS and now I manually patch some of the stuff to go via `/usr/bin/env`.

From all of the above comments, I do not understand why rewriting
`#!/usr/bin/env python` to `#!/usr/bin/env /nix/store/<hash>/bin/python` is not an option.

This should still be less than 128 characters, and `/usr/bin/env` is available on NixOS (and all other systems), so there is no need to have it call `env` with a store path.

Since this is only an issue when the interpreter being called via the shebang line is itself a script, the `patchShebangs` function could keep its current behavior when the interpreter is not a script.

I can submit a PR for this change, unless there is a reason why this solution does not work.
