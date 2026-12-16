From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: fix automated login and config.d changes on switch
Date: Wed, 16 Dec 2026 23:02:12 +0000
Message-ID: <591723.c7788619251@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723#issuecomment-7788619251
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, I adopted your suggestion with `unitConfig.ConditionPathExists` and worked it into commit 2. Commit 4 contains two new subtests for it: without the key the login is skipped, and with the key it starts on the next switch.
Two things change in behaviour as a result:

* If the key is missing or the path is wrong, the unit is now silently skipped at boot as well. On `master` it fails visibly at that point. So a typo in the path is noticed less quickly than before.
* If the key only appears later, the login does not start by itself, but only on the next switch, on a restart of the client or after a reboot.

I deliberately did not add a `.path` unit here, which would cover the second point. You wrote that this can be a follow-up PR, and that is how I would do it too.
All subtests pass, `nixfmt` is clean, and the branch can be merged without conflicts. The two changed commits additionally carry an `Assisted-by` trailer.

*Translated from German with Claude Code.*
