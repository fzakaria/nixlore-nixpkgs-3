From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma: 5.10.5 -> 5.11.1
Date: Thu, 19 Oct 2017 11:21:16 +0000
Message-ID: <30305.c337878240@nixpkgs.nixlore.dev>
In-Reply-To: <30305@nixpkgs.nixlore.dev>
References: <30305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30305#issuecomment-337878240
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we have uncovered yet another bug in sddm.

Nope, we're hitting this QML cache invalidation bug:
https://bugreports.qt.io/browse/QTBUG-62302

You can work around it by removing `/var/lib/sddm/.cache/sddm-greeter/qmlcache`.

I will see about backporting this patch to our Qt. 😃 

EDIT: We actually have this patch in Qt 5.9.2. It seems like maybe if the last caches were generated with Qt 5.9.1, they still aren't invalidated properly. To be safe, I think we just need to obliterate the QML cache before every SDDM start.
