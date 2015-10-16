From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Fri, 16 Oct 2015 18:21:35 +0000
Message-ID: <10421.c148791604@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-148791604
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!  I'll have to look into this more later.  The one thing that jumps out at me is that you're loading the notification plugin from an old version of Claws (`/nix/store/wysp...`), which might cause some weirdness with dynamic linking.  I'd recommend changing the `[Plugins_GTK2]` section to have version-agnostic paths (e.g. `/run/current-system/sw/lib/claws-mail/plugins/...`).  It's a pain to do this when loading the plugins through the UI, because you can tell the file picker to use the `/run/current-system` path, but the next time you open the dialog, it's resolved the symlinks and is using the `/nix/store` path so you have to navigate all over again.

I'm not entirely sure Claws how uses this section though.  I share `~/.claws-mail` between Gentoo and NixOS so it only had `/usr/lib64/claws-mail/plugins` paths in it, but the NixOS Claws still found its plugins somehow (maybe falling back to its install dir; if this is the case then this section should probably just not be used on Nix).

Updating my system to where you are on the channel now, we'll see if that causes problems :).
