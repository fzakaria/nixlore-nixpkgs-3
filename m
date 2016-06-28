From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Tue, 28 Jun 2016 20:19:34 +0000
Message-ID: <16514.c229170164@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-229170164
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also affected. This is very annoying on my remote web server, even if dbus seems to start correctly after failing.
I cannot reproduce the issue by reloading the dbus unit. It only occurs when nixos-rebuild reloads it...

This is the commit causing the issue.
Look at 68a4a6df3971d66aa988bba680351a30fbadbed3, it simply removed /etc/dbus-1/system.conf by removing the `cp ...` line and the following sed.

@wkennington, Your input would be much appreciated here. What do you think. Could it be that dbus fails on reload but not on (re)start ? Why does it only happen with nixos-rebuild switch/test ?
