From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 03:46:38 +0000
Message-ID: <24986.rc153389347@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153389347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    python3.pkgs.systemd
> +    python3.pkgs.distutils_extra
> +    python3.pkgs.pyatspi
> +    glib
> +  ];
> +
> +  buildInputs = [
> +    glib gobjectIntrospection gsettings_desktop_schemas gnome3.dconf wrapGAppsHook

It does not seem `gobjectIntrospection` is required.
