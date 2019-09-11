From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 11:06:15 +0000
Message-ID: <67951.rc323182353@nixpkgs.nixlore.dev>
In-Reply-To: <67951.patch.86f8895abbfd@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev> <67951.patch.86f8895abbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#discussion_r323182353
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -0,0 +1,27 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  name = "mailman-web-0";
> +
> +  unpackPhase = ":";
> +
> +  installPhase = ''

these could be moved to `$out/${python.sitePackages}`
