From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix KDE packages
Date: Thu, 17 Dec 2015 16:10:45 +0000
Message-ID: <11778.c165496543@nixpkgs.nixlore.dev>
In-Reply-To: <11778@nixpkgs.nixlore.dev>
References: <11778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11778#issuecomment-165496543
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that it was working when I added it, but I'm not currently using it.

Hm, if it used to work, the problem is probably the Qt 5.4 -> Qt 5.5 upgrade. It was actually using a mixture of Qt 5.4 and Qt 5.5 before because all the KDE 5 packages are built with Qt 5.5. I'm a little surprised that didn't cause problems.

> My plan is to build a nice graphical installer for NixOS using calamares at some point.

:+1: I haven't gotten rid of it, it just needed to be moved into `kde5PackagesFun`. That ensures its dependencies are all consistent (same version of Qt, etc.).
