From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 23:25:07 +0000
Message-ID: <44217.rc206353230@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206351503@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206353230
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    gobjectIntrospection
> +    meson
> +    ninja
> +    pkgconfig
> +
> +    appstream-glib
> +    desktop-file-utils
> +  ];

I hadn't investigated what these were for, I just saw they were optional but not found so I added them. Looks like they aren't about documentation, they're just there to validate that various static files are correctly formatted. You're right, we don't need them at package-build time.
