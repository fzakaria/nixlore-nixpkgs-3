From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Tue, 26 Mar 2019 14:07:16 +0000
Message-ID: <58277.rc269120041@nixpkgs.nixlore.dev>
In-Reply-To: <58277.rc269085960@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.rc269085960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r269120041
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
> @@ -67,12 +85,29 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dpdf=enabled"
> +    "-Dps=enabled"
> +    "-Dtiff=enabled"
> +    "-Ddvi=enabled"
> +    "-Dt1lib=enabled"
> +    "-Dxps=${if supportXPS then "enabled" else "disabled"}"
> +    "-Dmultimedia=${if supportMultimedia then "enabled" else "disabled"}"
> +    "-Dgtk_unix_print=enabled"

I did not really think it through when I added it :stuck_out_tongue_winking_eye:
