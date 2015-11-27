From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 27 Nov 2015 16:14:34 +0000
Message-ID: <7701.c160168475@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-160168475
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok new proposal https://github.com/lethalman/nixpkgs/commit/e62540553ce51c8bb19deb35aae7160ff54fdfe7 @edolstra @vcunat :
1. Remove `outputsToLink` from `buildEnv`. It's just broken, because it will include `.dev` in most cases.
2. Add the logic in system-path: `for each pkg in systemPackages: add pkg + outputsToLink, except .dev`.

It's ok for backwards compatibility, no need to put `su` in `outputsToLink`, no confusing logic in the generic `buildEnv`.
