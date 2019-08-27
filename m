From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 27 Aug 2019 10:43:56 +0000
Message-ID: <5071.c525246206@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-525246206
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that without xwayland explicitly installed firefox-wayland will not work.

Just tested this and got the same result on my system. It doesn't crash/terminate, doesn't print any warning/error messages  to the console, and also doesn't create a window (i.e. it seems to do basically nothing).

It's probably an upstream bug due to leftovers from X11. strace might help, but I don't have time to investigate this.

However, with `xwayland` installed it works and creates a Wayland window as expected (at least the main browser window). It might also need XWayland for something else and I also see the following warning on the console (when XWayland is installed):
```
invalid cast form 'GdkWaylandDisplay' to 'GdkX11Display'
```
