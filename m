From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 45.8.0 -> 52.0
Date: Tue, 04 Apr 2017 14:50:23 +0000
Message-ID: <24623.rc109684364@nixpkgs.nixlore.dev>
In-Reply-To: <24623.patch.ae7b33d21f2e@nixpkgs.nixlore.dev>
References: <24623@nixpkgs.nixlore.dev> <24623.patch.ae7b33d21f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24623#discussion_r109684364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -146,6 +151,11 @@ stdenv.mkDerivation {
>        GenericName=Mail Reader
>        Categories=Application;Network;
>        EOF
> +
> +      wrapProgram "$out/bin/thunderbird" \
> +        --argv0 "$out/bin/.thunderbird-wrapped" \
> +        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:" \
> +        --suffix XDG_DATA_DIRS : "$XDG_ICON_DIRS"

I suppose `wrapGAppsHook` can be also used here, right @abbradar?
