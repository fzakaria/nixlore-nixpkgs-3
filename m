From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 6.3.0.4 -> 6.3.2.1
Date: Tue, 10 Sep 2019 20:08:45 +0000
Message-ID: <68414.c530098980@nixpkgs.nixlore.dev>
In-Reply-To: <68414@nixpkgs.nixlore.dev>
References: <68414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68414#issuecomment-530098980
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. KDE integration apparently needs quite a bit of care… But oh well, everything is reasonable, it's just the amount of small things.

Re: Still: yes, probably, it would be nice to have the same there.

Re: KDE and GTK3 — our Qt5 depends on GTK3, even just `qt5.qtbase`. Is there any point to complicate things further if closure won't change?

Re: Still and Fresh — the idea is (or was by now?) to have a clean Fresh expression that changes when upstream changes something; and it doesn't need complicated version conditionals that will be left in place beyond the time of relevance; the Still expression gets overwritten by a copy of Fresh on minor version bumps and then typically only gets patchlevel bumps. But now the rate of upstream buildsystem changes is lower and a unified expression would not be full of kludges.
