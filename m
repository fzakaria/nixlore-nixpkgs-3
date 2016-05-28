From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Sat, 28 May 2016 20:11:05 +0000
Message-ID: <15498.c222327517@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-222327517
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yay! Sounds nice, what do you think of patching Qt to search plugins in /run/current-system/sw/lib/qt${major}.${minor} (or alike)?

We could do that. The only thing that should be loaded from `$NIX_PROFILES/lib/qt-5.x` is input methods, though; Qt upstream claims that building input methods with the latest available Qt is good enough, in which case all Qt 5 versions could simply load input methods from `$NIX_PROFILES/lib/qt5`. I think I will try the simpler approach first, but keeping such a patch in mind if we encounter trouble.
