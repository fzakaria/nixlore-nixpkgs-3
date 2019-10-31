From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepalived: 1.4.2 -> 1.4.5, patch CVE-2018-19115
Date: Thu, 31 Oct 2019 15:21:40 +0000
Message-ID: <72278.c548427622@nixpkgs.nixlore.dev>
In-Reply-To: <72278@nixpkgs.nixlore.dev>
References: <72278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72278#issuecomment-548427622
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should backport patch _and_ version bump here. This is an old enough codebase, surely there is some bugfixes worth shipping in the release.

Note that upstream calls for distros updating to 2.x on [its homepage](https://www.keepalived.org/index.html) :

> [October 21, 2018] This short note to encourage every package mainteners to update keepalived distro package. Most of current version shipped with major distro are stuck to 1.3.X release. Keepalived code present in git master branch must be considered as stable and futur proof. We do not backport bugfixes and extensions to previous release, dev circle is an allways forward release process. So you are strongly encouraged to upgrade to last 2.X release which provides extensive work, extensions and bugfixes

In our case it would also mean revamping the associated service module. Although it's not a highly complex service, it's probably best done by someone actually using it.
