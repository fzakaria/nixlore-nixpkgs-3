From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Sun, 10 Sep 2017 20:03:36 +0000
Message-ID: <29184.rc137958754@nixpkgs.nixlore.dev>
In-Reply-To: <29184.rc137956934@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.rc137956934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r137958754
X-GitHub-Login: Ma27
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

why though? You might want to configure the configuration file as a derivation (I do this ATM) and then it's placed in `~/.nix-profile` for instance.
