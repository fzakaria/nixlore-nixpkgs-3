From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 03:21:17 +0000
Message-ID: <75328.rc355249130@nixpkgs.nixlore.dev>
In-Reply-To: <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355249130
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,221 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --argv0 "$target"
> +      --set MOZ_APP_LAUNCHER thunderbird
> +      --set MOZ_LEGACY_PROFILES 1
> +      --set MOZ_ALLOW_DOWNGRADE 1
> +      # https://github.com/NixOS/nixpkgs/pull/61980
> +      --set SNAP_NAME "thunderbird"
> +    )

Even if we can't let `wrapGAppsHook` do the wrapping, could you move this into `preFixup`?
And actual manual wrapping there as well.
