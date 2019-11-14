From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 23:37:57 +0000
Message-ID: <73378.rc346600999@nixpkgs.nixlore.dev>
In-Reply-To: <73378.rc346568790@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.rc346568790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346600999
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +
> +    # Sorta deal with duplicate wayland-sessions and xsessions.
> +    # Needed for the situation in gnome-session.
> +    for i, file in enumerate(session_files):
> +        if len(session_files) < 2:
> +            break
> +        else:
> +            if "/xsessions/" in file:

yes
