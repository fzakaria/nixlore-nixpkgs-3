From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Sun, 10 Sep 2017 22:18:40 +0000
Message-ID: <29184.rc137961604@nixpkgs.nixlore.dev>
In-Reply-To: <29184.rc137956934@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.rc137956934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r137961604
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

Fair enough, I don't have any strong feelings about it. The main downside I can think of is that it makes it tricky to use the binary cache when having a non-null `configFile` value.
