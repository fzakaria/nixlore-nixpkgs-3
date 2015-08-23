From: "ecyrb" <ecyrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-gevent broken on Darwin
Date: Sun, 23 Aug 2015 00:35:07 +0000
Message-ID: <8569.c133767719@nixpkgs.nixlore.dev>
In-Reply-To: <8569@nixpkgs.nixlore.dev>
References: <8569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8569#issuecomment-133767719
X-GitHub-Login: ecyrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In pkgs/top-level/python-packages.nix, I changed gevent's "platforms = platforms.linux;" to "platforms = platforms.unix;" and it seemed to work.  (unix includes darwin)

gevent is based on libev, which according to the docs runs on linux, osx, bsd, solaris, aix, and windows, so I think this change should be okay.  See http://pod.tst.eu/http://cvs.schmorp.de/libev/ev.pod#PORTABILITY_NOTES
