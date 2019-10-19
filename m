From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Sat, 19 Oct 2019 22:06:47 +0000
Message-ID: <71390.c544201099@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-544201099
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be possible to do similar without security wrappers and systemd?

You basically need an executable with `cap_sys_nice=ep` or a security wrapper. It's possible to  copy the gnome-shell executable somewhere and setting `cap_sys_nice=ep`, but there's really no precedence or infrastructure to do that (I tested this by hardcoding this in the security wrapper setup, and it does work).

To actually launch sessions with the capability it just seemed cleanest to do it as a service override. That keeps the separation between NixOS and nixpkgs, and the security wrapper code can live together with the override.

> I also believe this is an experimental feature, so I don't think it's on by default.

Right, totally forgot that (I apparently turned it on a long time ago :joy: ). 

> Could you add an option `services.gnome3.core-shell.realtimeScheduling`

Yep, that makes sense :+1: The gsettings override only acts as a default right? It doesn't override anything if the option is set in the users database?

Fedora sets cap_sys_nice by default (https://src.fedoraproject.org/rpms/gnome-shell/blob/f31/f/gnome-shell.spec#_173), so I think that's fine to launch through the wrapper by default (that way it's possible to enable it through dconf-editor etc. too).
