From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qtox cannot find libQt5OpenGL
Date: Mon, 30 May 2016 21:38:02 +0000
Message-ID: <15744.c222557387@nixpkgs.nixlore.dev>
In-Reply-To: <15744@nixpkgs.nixlore.dev>
References: <15744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15744#issuecomment-222557387
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to fix the install phase, getting it to install the .desktop file would be nice. I think there's something wrong with the qtox.pro file (around line 180 I think) that causes "make install" to ignore the prefix set and install to /usr/, so whoever packaged it probably worked around it by doing a manual installPhase.
