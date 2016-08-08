From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt56: purge all refrences to gtk, solves all of the theme problems
Date: Mon, 08 Aug 2016 12:41:28 +0000
Message-ID: <17370.c238223594@nixpkgs.nixlore.dev>
In-Reply-To: <17370@nixpkgs.nixlore.dev>
References: <17370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17370#issuecomment-238223594
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it was working for me before when I've installed qt5.qtbase.gtk

It worked when it was installed; the problem was it didn't work when it wasn't, unless you used KDE.

> maybe we can patch Qt to skip trying to use GTK when whatever it needs from qt5.qtbase.gtk is not found?

That would work, but before doing so, we should check how much GTK increases the closure size. I have GTK 3 unconditionally enabled in Qt 5.7 and it only increases the closure size about 5%.
