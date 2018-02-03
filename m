From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sat, 03 Feb 2018 09:58:31 +0000
Message-ID: <5071.c362794905@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-362794905
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to run Gnome Shell (3.26 in my case) on Wayland like this now:
```
XDG_SESSION_TYPE=wayland dbus-run-session $(nix-build --no-out-link '<nixpkgs>' -A gnome3.gnome_session)/bin/gnome-session
```
