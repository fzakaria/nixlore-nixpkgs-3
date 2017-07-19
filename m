From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS file for review requests
Date: Wed, 19 Jul 2017 12:37:25 +0000
Message-ID: <27499.c316372123@nixpkgs.nixlore.dev>
In-Reply-To: <27499@nixpkgs.nixlore.dev>
References: <27499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27499#issuecomment-316372123
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I see 2 problems with CODEOWNERS:

* It duplicates `meta.maintainers` (for packages and modules) and thus can get out of sync.

* Since it's a single file, it will be the source of a large number of merge conflicts. E.g. a cherry-pick on the stable branch will become much more likely to fail.

So my preference would be to use CODEOWNERS only for files that are not covered by `meta.maintainers`.
