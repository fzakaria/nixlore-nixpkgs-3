From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 01 Feb 2019 23:15:51 +0000
Message-ID: <54278.c459900595@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-459900595
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I used a tweaked version of @jtojnar's expression to run a bisect against gdk-pixbuf which narrowed things down to changes introduced in https://gitlab.gnome.org/GNOME/gdk-pixbuf/commit/c60ffd502cf84ca67777ebf4aa87e65057bd46e0 which, to my very superficial understanding, make the older loader feed garbage to libpng because the layout of some internal data structure has changed.
I applied https://gitlab.gnome.org/GNOME/gdk-pixbuf/commit/5dd78ae0f43666206848bd7223689b9547056933 and https://gitlab.gnome.org/GNOME/gdk-pixbuf/commit/ce9622582221fc7b166dfecf5300b497f737759c to gdk_pixbuf from 18.09 (from what I gather the commits make the loaders use public API instead of prodding said data structure directly) and that seems to keep them compatible across versions in my limited testing.
