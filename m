From: "frio" <frio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Fri, 06 Sep 2019 02:46:42 +0000
Message-ID: <67779.c528685402@nixpkgs.nixlore.dev>
In-Reply-To: <67779@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#issuecomment-528685402
X-GitHub-Login: frio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a similar package I've been working on.  There's a few more patches I've added in prep for a NixOS module to add the daemon; in particular, setting the default config file location (`/usr/share/gamemode` won't exist in a running NixOS), fixing the dlopen call, and fixing the polkit calls.  I *don't* have the LD_LIBRARY changes you do, so maybe the second two changes I've made are redundant.  If you're OK with this sitting for a day (work's busy atm), I can push you the config file patch?

Also -- some games that can be run with this are still 32-bit, so I tried to get a multiarch build going but eventually had to give up.  Have you looked into that at all?  (Oh, and -- once done, I might see if we can add this as a dependency for Lutris so that it can toggle gamemode on).

This is exciting, thanks for doing this :).
