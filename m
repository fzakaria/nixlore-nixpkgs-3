From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Sat, 19 Oct 2019 22:12:24 +0000
Message-ID: <71390.c544201462@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-544201462
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You basically need an executable with cap_sys_nice=ep or a security wrapper. It's possible to copy the gnome-shell executable somewhere and setting cap_sys_nice=ep, but there's really no precedence or infrastructure to do that (I tested this by hardcoding this in the security wrapper setup, and it does work).

> To actually launch sessions with the capability it just seemed cleanest to do it as a service override. That keeps the separation between NixOS and nixpkgs, and the security wrapper code can live together with the override.

Umm, by using systemd I meant a service override. But with 
* https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Capabilities
