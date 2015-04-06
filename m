From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 16:47:34 +0000
Message-ID: <7212.c90147851@nixpkgs.nixlore.dev>
In-Reply-To: <7212@nixpkgs.nixlore.dev>
References: <7212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7212#issuecomment-90147851
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few dimensions to something like a 'Hardened NixOS':
- Binary hardening (e.g. full non-lazy PLT entries with RELRO protection, PIE with SSP and FORTIFY_SOURCE (and possibly `--ssp-buffer-size=1`), non-optimization of integer-overflow tests, full stack protection e.g. `-fstack-protector-all`, or with GCC 4.9 we could be more lenient and go with `-fstack-protector-strong`.)
- Binary determinism. This is #2281 for `system_tarball_pc`.
- Process and service hardening (e.g. private `/tmp` for daemons, restricted `/dev` access, disallowing `/home`.) Lots of these can be done via `systemd` with minimal surface area changes (the `tor` module is an example of one that does decent enforcement).
- Kernel enhancements; `grsecurity` support works with my module, but it's a bit unwield-ly, and I think it could be simplified maybe. Otherwise I think this works pretty well.
- MAC/RBAC. We already have AppArmor in place for particular services but we A) don't enable it by default or B) enforce policies on many things; I think Transmission has a policy, but that's all. This is also low effort. (FWIW, I decidedly went with supporting AppArmor because the policies are simple as opposed to SELinux, which I think is an important selling point when you have to maintain them with a small team).
  - `grsecurity` comes with `gradm` which is totally awesome, but I think may have some bugs on NixOS, and we haven't figured out the policy on how to manage these rules yet (e.g. to reconcile with the self learning mode).

This component addresses 1. We should really address all of them. I'll create a ticket for this as a sort of meta-issue, thanks.
