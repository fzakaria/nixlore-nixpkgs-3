From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 04:14:32 +0000
Message-ID: <24986.rc153391863@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc153389386@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc153389386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153391863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib gobjectIntrospection gsettings_desktop_schemas gnome3.dconf wrapGAppsHook
> +  ] ++ stdenv.lib.optional atspiSupport at_spi2_core;
> +
> +  preBuild = ''
> +    rm -r Onboard/pypredict/attic

I see now. It works fine for me with the directory not removed but given the reasoning above, removing it is fine. Link to https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-296114062 would be enough.
