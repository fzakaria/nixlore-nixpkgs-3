From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] wget: disable feature responsible for CVE-2018-20483
Date: Fri, 28 Dec 2018 13:19:40 +0000
Message-ID: <52979.c450358168@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979#issuecomment-450358168
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In another episode of "things that seem easy are painful": the CVE fix patches modify wget's info manual sources. That means we can't rely on the prebuild info manual shipped with the 1.19.5 tarball anymore, we have to build it from source. Except the version of texinfo currently in 18.09 goes in an infinite loop when processing wget's texinfo manual with LC_ALL=C (why? not sure! there is a "perl.patch" in the texinfo dir in nixpkgs which I suspect would fix this, but no package actually uses this perl.patch...)

Given that backporting would also be a behavior change (since the patch removes the --no-xattr flag and replaces it with --xattr), I think for now it's better to just --disable-xattr at configure time.

Any more thoughts on this?
