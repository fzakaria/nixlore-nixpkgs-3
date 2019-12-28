From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Sat, 28 Dec 2019 07:22:10 +0000
Message-ID: <76540.rc361781424@nixpkgs.nixlore.dev>
In-Reply-To: <76540.rc361780857@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev> <76540.rc361780857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540#discussion_r361781424
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py b/pkgs/desktops/gnome-3/misc/gnome-screensaver/gnome-xscreensaver/setup.py
> @@ -0,0 +1,12 @@
> [...]
> +setup(
> +  name='gnome-xscreensaver',
> +  version='0.1.0',
> +  py_modules=['gnomexscreensaver'],
> +  install_requires=['pygobject'],
> +  entry_points='''
> +      [console_scripts]
> +      gnome-screensaver=gnomexscreensaver:main

I want this to be a drop-in replacement for `gnome-screensaver`, hence the executable name.
