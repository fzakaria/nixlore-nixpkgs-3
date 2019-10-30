From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Wed, 30 Oct 2019 13:18:59 +0000
Message-ID: <72057.rc340606613@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339854507@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339854507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r340606613
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "-Dsysconfdir=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/elogind/elogind/releases;
> +    description = ''The systemd project's "logind", extracted to a standalone package'';
> +    platforms = platforms.linux; # probably more
> +    license = licenses.gpl2;

Ah, I see:

https://github.com/elogind/elogind/commit/5430f7f2bc7330f3088b894166bf3524a067e3d8

They relicensed to LGPL, but:

> Some udev bits continue to be GPL2+ for now, but we are looking into
relicensing them too, to allow free copy/paste of all code within
systemd.

https://github.com/elogind/elogind/commit/5430f7f2bc7330f3088b894166bf3524a067e3d8#diff-c47c7c7383225ab55ff591cb59c41e6bR32

Since logind doesn't use those, I'll change `license` to `lgpl21Plus`.
