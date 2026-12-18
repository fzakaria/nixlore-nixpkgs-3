From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: fix binsh activation leaving stale /.bin.tmp directory
Date: Fri, 18 Dec 2026 04:03:33 +0000
Message-ID: <603960.c7829748834@nixpkgs.nixlore.dev>
In-Reply-To: <603960@nixpkgs.nixlore.dev>
References: <603960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603960#issuecomment-7829748834
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix might break existing configurations that expect / rely on extra paths in `/bin` (e.g. via [`security.ipa`](https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/security/ipa.nix#L149-L163)).

Though I believe this was already the case in @r-vdp's [original PR](https://github.com/NixOS/nixpkgs/pull/582670), and was actually mentioned in the [older discussion](https://github.com/NixOS/nixpkgs/pull/185040) on this topic:

> Before migrating existing setups, check that `/bin` only contains `sh` to avoid deleting things a user might have put in `/bin` (although they shouldn't have!). I'm not sure whether we should error out in this scenario or just continue with the activation.

I'm not sure what the proper fix is, as copying existing `/bin` contents into `/usr/bin` would also be impure. Maybe print a warning and leave `/.bin.tmp` around so users can see what they need to migrate?

A more "correct" (although heavyweight) option I think would be to guard the `/usr`-merge layout change behind a `stateVersion` check, but AFAIK we're trying to reduce usage of `stateVersion`.

(Also, I don't mean to start a witch-hunt, and if this is out of line please hide/flag my comment, but the original PR description did not follow the PR template, which coupled with the multi-paragraph commit message leads me to think this PR includes undisclosed AI assistance.)
