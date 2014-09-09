From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: /dev/fuse should have fuse group
Date: Tue, 09 Sep 2014 12:19:39 +0000
Message-ID: <4011.c54960575@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011#issuecomment-54960575
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the whole point of fuse is that you don't need root permissions to mount things.
See also https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=368674

I also have to rework this PR, since I just found `/etc/udev/rules.d/99-fuse.rules` in the package, which should be used instead.
