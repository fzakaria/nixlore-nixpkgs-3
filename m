From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Sun, 10 Sep 2017 18:45:57 +0000
Message-ID: <29184.rc137956934@nixpkgs.nixlore.dev>
In-Reply-To: <29184.patch.178251001a65@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.patch.178251001a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r137956934
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/yabar/default.nix b/pkgs/applications/window-managers/yabar/default.nix
> @@ -29,6 +30,13 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      mkdir -p $out/share/yabar/examples
>      cp -v examples/*.config $out/share/yabar/examples
> +
> +    ${lib.optionalString (configFile != null)
> +      ''
> +        wrapProgram "$out/bin/yabar" \
> +          --add-flags "-c ${configFile}"

It's a bit unusual to make command flags configurable in the package derivation, looking at the yabar man page it seems to read `~/.config/yabar/yabar.conf` by default so the `-c` flag is not mandatory.
