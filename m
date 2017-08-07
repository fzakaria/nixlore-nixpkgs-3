From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 21:14:45 +0000
Message-ID: <28001.c320782619@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320782619
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm misunderstanding a thing or two about the whole 'mass rebuild' thingamajig, but #19050 is linked to from the [Pending Mass Rebuilds](https://github.com/NixOS/nixpkgs/projects/7) page because it modifies `writeTextFile`. *This* PR does not, thus a mass rebuild should not be necessary.

The aforementioned PR was, in the end, merged to `master`, not `staging`.

I could introduce another builder (e.g. `writeShellScriptBinShellchecked`) that includes `shellcheck` in its `checkPhase`, and have `writeShellScriptBin` continue using `sh -n`. With that, we'd be able to use `writeShellScriptBin` where it's sensible to do so, and still provide a ready-made solution for stricter checking during development. With a "soft disallow" on `writeShellScriptBinShellchecked` in PRs, build times should not suffer (because evaluation of `${shellcheck}` would never be forced outside of development). Correct?

Would this be an acceptable way forward?
