From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: 7 -> 10
Date: Sat, 11 Apr 2020 22:23:01 +0000
Message-ID: <85034.r391804769@nixpkgs.nixlore.dev>
In-Reply-To: <85034@nixpkgs.nixlore.dev>
References: <85034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85034#pullrequestreview-391804769
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this PR, but the approach might unfortunately a bit too simplistic (though I haven't had a closer look yet).

> Why on earth is llvmPackages still pointing at 7?

Most likely because it's a lot of work to switch the default. You basically need to rebuild all reverse dependencies (could easily be a few thousand packages, but I haven't actually checked this), determine which ones break due to this changes, and fix the breakages and/or notify the maintainers.

Testing this change probably requires a beefy machine for `nixpkgs-review` or a dedicated Hydra jobset.

Regarding this PR: The commits should be squashed (but this can also be done when merging) and after determining the number of rebuilds this causes it might have to go into `staging` (which seems like a good idea anyway, but in case it causes only a few rebuilds as we built most packages with GCC it might theoretically be ok for `master` as well).

Anyway this is basically just a quick FYI / heads up that `nixpkgs-review` is a requirement for this PR (or a Hydra jobset if this causes too many rebuilds).
