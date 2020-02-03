From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: init at 2.1.1
Date: Mon, 03 Feb 2020 06:18:08 +0000
Message-ID: <78859.rc373936274@nixpkgs.nixlore.dev>
In-Reply-To: <78859.rc372988105@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev> <78859.rc372988105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859#discussion_r373936274
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libgee
> +    json-glib
> +    sqlite
> +    libsoup
> +    gtk3
> +    pantheon.granite
> +    webkitgtk
> +    appstream

Don't remember! Possibly sources:

* I've been tracking this since before it was usable, maybe it needed/asked for it previously and I missed the drop
* The in-tree `debian/control` mentions `appstream` in `Build-Depends:` so maybe based initial deps on that list
* I maybe copied from another expression that does need appstream :3.

In short, thank you for checking these and pushing back on unnecessary deps-- this has been working so I forgot I put it together rather sloppily.  Sorry about that :3.

FWIW I believe `libical` isn't asked for when a sufficiently new `libecal` (`evolution-data-server`) but I provided anyway so this works with, for example, my tree which has yet to om nom the gnome 3.34 updates O:).

But I'm happy to remove it, which is why I bring it up ;).
