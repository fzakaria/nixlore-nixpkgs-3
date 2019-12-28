From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Sat, 28 Dec 2019 07:24:11 +0000
Message-ID: <76540.rc361781524@nixpkgs.nixlore.dev>
In-Reply-To: <76540.rc361781338@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev> <76540.rc361781338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540#discussion_r361781524
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
> @@ -0,0 +1,229 @@
> [...]
> +    if blank_time == None:
> +      return 0
> +    else:
> +      time = datetime.now()
> +      return int((time - blank_time).total_seconds())
> +
> +def GetSessionIdle():
> +  # TODO: is this possible to implement?

It doesn't report idleness unfortunately.
