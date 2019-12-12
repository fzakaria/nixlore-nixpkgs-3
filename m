From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Thu, 12 Dec 2019 22:08:18 +0000
Message-ID: <72418.c565208967@nixpkgs.nixlore.dev>
In-Reply-To: <72418@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#issuecomment-565208967
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Download isn't controlled by lazy evaluation.  You had to explicitly mark some parts as `optional withGui` and other parts as not.

Very generally speaking, the more we are explicit about this sort of thing, the more likely it is to cause problems in future revisions when things change and we end up unnecessarily downloading objects for build configurations that do not need them.  If we make things implicit than the downloads will exactly occur when the expressions `${desktop}` and `${pixmap}` end up in the derivation structure's value.

However you strongly prefer things the way you've written them, I won't object any further.
