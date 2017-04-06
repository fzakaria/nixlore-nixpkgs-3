From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 45.8.0 -> 52.0
Date: Thu, 06 Apr 2017 12:08:42 +0000
Message-ID: <24623.rc110144664@nixpkgs.nixlore.dev>
In-Reply-To: <24623.rc109684364@nixpkgs.nixlore.dev>
References: <24623@nixpkgs.nixlore.dev> <24623.rc109684364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24623#discussion_r110144664
X-GitHub-Login: abbradar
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

Correct!
