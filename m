From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sun, 10 Aug 2014 08:10:38 +0000
Message-ID: <247.c51708999@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-51708999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**pixbuf loaders**, state: (correct me if I'm wrong, please) It is another instance of the "plugin problem" we often encounter. However, this one is special, as typically apps only need the loaders distributed with the library itself (and no variable setting is needed to find them as long as we have `GDK_PIXBUF_LIBDIR/gdk-pixbuf-2.0/2.10.0/loaders.cache` on its place). The only other common loader I found is from librsvg which is used very much in gnome3 stuff. (I tried also searching for other loaders in Ubuntu http://packages.ubuntu.com/search?suite=trusty&arch=any&mode=filename&searchon=contents&keywords=libpixbufloader .)

When it's this simple, I think the best trigger is just having librsvg in build inputs. That could e.g. define that `GDK_PIXBUF_MODULE_FILE` variable via an env hook, so it's available _both_ at build- and run-time. (No changes needed in expressions using this variable.) As you say, that extra `loaders.cache` in each build seems superfluous. We can have just one file, probably in librsvg output directly. We could again generalize that later if need be, but ATM splitting the loaders.cache generation would complicate its export via env hooks.

As for IM modules, I haven't really encountered those yet. I guess it will be different -- more like the usual "plugin problem" -- with a larger range of choice, different _people_ (not packages) wanting different plugins...
