From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Wed, 27 Apr 2016 17:50:41 +0000
Message-ID: <15024.c215169484@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-215169484
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we have that in common too. I guess that it works fine as long as Xfce's panel is used. GIven that autostarts can't be ordered in any way, I see nothing better than to add some shell script that starts everything in correct order to autostart, somehow waiting for `xfdesktop` to finish initializing... at this point my patch starts to sound better :D 

I've looked more at the other two -- we cannot fix `xfe4-notifyd` because it claims to be The notification manager and is started by D-Bus; and while the panel can be removed via session settings, it comes back when you clear or when Xfce forgets them (happens sometimes) and is annoying to remove.

So sadly I'm back to the original solution at this point...
