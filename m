From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 27 Nov 2015 13:53:57 +0000
Message-ID: <7701.c160144614@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-160144614
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed solution for the system-path: https://github.com/lethalman/nixpkgs/commit/3c744f33e6c50fd4ce22c9f5842a70c4f1582e49.

Actually `su` is not in system path because it's filtered by that `paths = let ...` which does not take in account `outputsToLink`.

Also neither `pathsToLink` nor `outputsToLink` are passed to `buildEnv` because of a bad merge, fixed that.

Finally a change to `buildEnv`: do not include `drv` if `outputsToLink` is specified. I think it's more clear, and easier to manage for system-path, to either pass directly `drv.out1 drv.out2...` with empty `outputsToLink`, or `drv` with non-empty `outputsToLink`. Otherwise `.dev` would be included in the current situation.

I was able to build the gnome test successfully with this fix, now testing kde4.

cc @vcunat @edolstra
