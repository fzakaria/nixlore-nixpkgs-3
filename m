From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 12:29:34 +0000
Message-ID: <81917.rc415770158@nixpkgs.nixlore.dev>
In-Reply-To: <81917@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r415770158
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -23,6 +23,7 @@
>  , gtk3Support ? true, gtk2, gtk3, wrapGAppsHook
>  , waylandSupport ? true, libxkbcommon
>  , gssSupport ? true, kerberos
> +, vaapiSupport ? true, libva

This should probably be version gated. The old esr version doesn't support this I guess?

We would default that to `true` with the next ESR release.
