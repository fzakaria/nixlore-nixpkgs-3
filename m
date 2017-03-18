From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: init at 0.8.13
Date: Sat, 18 Mar 2017 19:03:51 +0000
Message-ID: <23967.c287567381@nixpkgs.nixlore.dev>
In-Reply-To: <23967@nixpkgs.nixlore.dev>
References: <23967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23967#issuecomment-287567381
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to remove. I comment out to test at times 😀

Sent from my iphone

On Mar 18, 2017, 2:02 PM -0500, Michael Raskin <notifications@github.com>, wrote:
>
> @7c6f434c requested changes on this pull request.
>
>
> In pkgs/development/libraries/umockdev/default.nix (https://github.com/NixOS/nixpkgs/pull/23967#discussion_r106788530):
>
> > + rev = version; + sha256 ="0bw2dpshlgbdwg5mhq4j22z474llpqix8pxii63r2bk5nhjc537k"; + }; + + buildInputs = [ glib systemd libgudev vala ]; + nativeBuildInputs = [ autoreconfHook pkgconfig ]; + + ### docs/gtk-doc.make not found + prePatch = '' + sed -i 's|include $(top_srcdir)/docs/gtk-doc.make||g' docs/reference/Makefile.am + sed -i 's|+=|=|g' docs/reference/Makefile.am + ''; + + preConfigure = '' + # sed -i 's|gobject-2.0 >= 2.32.0 gio-2.0 >= 2.32.0 gio-unix-2.0 >= 2.32.0)|gobject-2.0 >= 2.32.0, gio-2.0 >= 2.32.0, gio-unix-2.0 >= 2.32.0)|g' configure + '';
>
> This can be removed because the only line is commented out, right?
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23967#pullrequestreview-27731609), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL7y0LmCLsGGVKSoViFreDhfK25dgLks5rnCpigaJpZM4Mf_Ok).
>
>
>
