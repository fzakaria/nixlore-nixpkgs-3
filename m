From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-boxes: add glib-networking
Date: Wed, 06 Nov 2019 02:34:28 +0000
Message-ID: <72853.c550114776@nixpkgs.nixlore.dev>
In-Reply-To: <72853@nixpkgs.nixlore.dev>
References: <72853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72853#issuecomment-550114776
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for your replies!

I understand much better now.
FWIW I'm in favor of adding glib-networking directly when needed
... I just thought maybe there was a reason to not do so :).

All of this is great information and much appreciated.

Mostly I was asking because I believe I have various
'add glib-networking' commits (that should be revisited I'm sure)
and between this and the NixOS module wanted to pick your brains
about things.. perhaps so its clear if I should send upstream or
admit I was wrong (never! :P) and phase out locally haha.

Thanks all, carry on! O:)

On Tue, 05 Nov 2019 17:09:45 -0800, Jan Tojnar <notifications@github.com> wrote:
> Personally, I am not a fan of NixOS modules for adding functionality to apps, especially when the functionality is facilitated by binary files. In addition to being impure, which is yuck, issues can happen even in supposedly ABI stable libraries like gdk-pixbuf.
>
> The module is mostly there precisely for the cases when we miss some application needing to access HTTPS, but not all users have it enabled. And having it enabled covers the missing dependency, furthering its own necessity – not exactly fair.
>
> So for now, we are fixing the missing dependencies. Hopefully, we will disable the module by default soon. Same for other similar env vars like `GDK_PIXBUF_MODULE_FILE` and `GST_PLUGIN_SYSTEM_PATH_1_0`, though in the latter case we should probably convert derivations depending on gstreamer plug-ins into multi-level derivations to avoid rebuilds when adding ugly plugins or something.
>
> Note that the situation with glib-networking might be more complicated as potentially every glib application allowing users to work with files through gio should probably have that included, so that user can open remote files over HTTPS.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/72853#issuecomment-550094921Non-text part: text/html
