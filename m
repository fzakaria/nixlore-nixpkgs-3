From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 09:15:48 +0000
Message-ID: <72217.rc339961232@nixpkgs.nixlore.dev>
In-Reply-To: <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev> <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#discussion_r339961232
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig meson cmake ninja python wrapGAppsHook ];
> +  buildInputs = [ libpeas gtk3 libsoup json-glib webkitgtk python ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Gnome Twitch: enjoy Twitch on your GNU/Linux desktop";
> +    homepage = "http://gnome-twitch.vinszent.com";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/vinszent/gnome-twitch/blob/master/player-backends/player-backend-gstreamer-cairo/gt-player-backend-gstreamer-cairo.c#L8
