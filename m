From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 09:17:02 +0000
Message-ID: <72217.rc339961786@nixpkgs.nixlore.dev>
In-Reply-To: <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev> <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#discussion_r339961786
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "vinszent";
> +    repo = "gnome-twitch";
> +    rev = "8e774a04fdd15fa4c9990918bf89295a232d1715";
> +    sha256 = "0pvxfwbv4fms2d0sp43jw83kp1i6gq03kg6gwy8b1fhp473gxrfj";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson cmake ninja python wrapGAppsHook ];
> +  buildInputs = [ libpeas gtk3 libsoup json-glib webkitgtk python ];

Where is `python` needed in the program? Also please add `glib` as it for needs this library, even if it's propagated.
