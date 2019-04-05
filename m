From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud cannot be downgraded
Date: Fri, 05 Apr 2019 17:55:14 +0000
Message-ID: <59025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59025
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27, in https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-480309261, mentions:
> (beware, downgrades aren't possible)

Is the upgrade properly gated behind `stateVersion`, then? I can't find any mention of `stateVersion` in the module, and it looks like there is a single `nextcloud` package.

And `nextcloud` has been bumped from 14 to 15 at least since 18.09.

I think we really need to backport to release-19.03 that `stateVersion` addition before 19.03 is released, by re-including nextcloud 14 and adding a `services.nextcloud.package` option that defaults to either nextcloud 14 or later depending on `stateVersion`.

@Ma27 Can you confirm or infirm this analysis?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59025
