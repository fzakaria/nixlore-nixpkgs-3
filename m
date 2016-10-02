From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 20:16:24 +0000
Message-ID: <19167.c250992973@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-250992973
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've written a more in-depth description of what I've changed. Also I went another way -- I now patch Java to use GTK automatically when it's available (not only if desktop is GNOME). This should be a cleaner way -- it avoids wrappers and possible options clashes.

I copy the description of the first patch here for more visibility:

This makes several adjustments around what is linked into JRE.
- system giflib, libjpeg, zlib are now used unconditionally;
- libstdc++ is linked dynamically.

For full version:
- GTK+ and GNOME libraries are linked;
- Extra X11 libraries are linked;
- CUPS is linked;
- libmagic (file) is linked.

For minimal version:
- All X11 support is removed;
- Sound support is removed.
- Fonts and their support are not linked.

jre8_headless is added as a minimal build.

Overall this adds support for all things GUI into the default Java build and
removes them from the minimal build.
