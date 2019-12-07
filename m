From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox: 70.0.1 -> 71.0
Date: Sat, 07 Dec 2019 12:34:31 +0000
Message-ID: <74905.c562847578@nixpkgs.nixlore.dev>
In-Reply-To: <74905@nixpkgs.nixlore.dev>
References: <74905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74905#issuecomment-562847578
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefox version bump seems to break indexedDB at least for some extensions and thus prevents saving their preferences on my machine. This happening both on master and 19.09. The issue has also been reported upstream and websites also seem to be affected though I haven't tested this yet. We should revert the firefox bump ASAP, at least on 19.09!

Fedora has the same problems: https://bugzilla.redhat.com/show_bug.cgi?id=1779762

One of the upstream reports is here: https://bugzilla.mozilla.org/show_bug.cgi?id=1601365

And this might be the root cause: https://bugzilla.mozilla.org/show_bug.cgi?id=1601707. We don't have GCC9 and thus might not be affected by the actual segfault described there but Comment 7 suggests that more fixes are needed to get extensions to work.

I will continue to investigate but wanted to share my findings as soon as possible.
