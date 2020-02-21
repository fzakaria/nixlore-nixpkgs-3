From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey: init at 0.1.3
Date: Fri, 21 Feb 2020 13:09:00 +0000
Message-ID: <79281.rc382572031@nixpkgs.nixlore.dev>
In-Reply-To: <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
References: <79281@nixpkgs.nixlore.dev> <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79281#discussion_r382572031
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hey/default.nix b/pkgs/tools/networking/hey/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    modSha256 = "0a00kcyagqczw0vhl8qs2xs1y8myw080y9kjs4qrcmj6kibdy55q";
> +
> +    meta = with lib; {
> +        description = "HTTP load generator, ApacheBench (ab) replacement";
> +        homepage = "https://github.com/rakyll/hey";
> +        license = licenses.asl20;
> +        maintainers = with maintainers; [ filalex77 ];
> +        platforms = platforms.all;

`buildGoModule` sets default `meta.platforms`: https://github.com/NixOS/nixpkgs/blob/f373ecec8f49b24c3070ab4f66a680bee06980a5/pkgs/development/go-modules/generic/default.nix#L216-217
