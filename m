From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Sat, 28 Dec 2019 07:15:01 +0000
Message-ID: <76540.rc361781188@nixpkgs.nixlore.dev>
In-Reply-To: <76540.patch.7d99da93b038@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev> <76540.patch.7d99da93b038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540#discussion_r361781188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/gnomexscreensaver.py
> @@ -0,0 +1,229 @@
> [...]
> +    return cookie
> +
> +def UnInhibit(cookie):
> +  with inhibition_lock:
> +    inhibitions.pop(cookie, None)
> +
> +def Throttle(app_name, reason, cookie):
> +  # TODO, not sure if this is possible

manpage suggests to turn off the monitor :laughing: https://www.jwz.org/xscreensaver/man3.html#4
