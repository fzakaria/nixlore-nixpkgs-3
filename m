From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29?= =?utf-8?q?=E2=80=A631}?=
Date: Mon, 24 Aug 2020 10:28:26 +0000
Message-ID: <60414.c679045623@nixpkgs.nixlore.dev>
In-Reply-To: <60414@nixpkgs.nixlore.dev>
References: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414#issuecomment-679045623
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The community would appreciate your effort in checking if the issue is still valid. If it isn't, please close it.

Adding ``glibcLocales`` to the shell indeed fixes the issue. Though this raises the question
as to whether that dependency needs to be explicitly added to *any* package that depends
on glibc and does some kind of text processing. Locales are a non-optional part of the C
standard and while it’s great to be able to drop the heavyweight dependency where you
know it’s irrelevant, it should not be absent in the default context.
