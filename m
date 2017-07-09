From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor aa-complain
Date: Sun, 09 Jul 2017 16:10:38 +0000
Message-ID: <26463.c313929201@nixpkgs.nixlore.dev>
In-Reply-To: <26463@nixpkgs.nixlore.dev>
References: <26463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26463#issuecomment-313929201
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the current version 2.10 of apparmor-utils refuse to start either.
e.g. aa-genprof
* is missing a [settings] section from config logprof.conf which it looks up in /etc/apparmor
* needs settings.profiledir
* needs correct parser, ldd and logger paths in settings.* from config
* refuses to start because of https://bugs.launchpad.net/apparmor/+bug/1513880

i managed to get it working by updating to version 2.10.2, but this made quite a rebuild :/
