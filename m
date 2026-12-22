From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libical: 3.0.20 -> 4.0.9
Date: Tue, 22 Dec 2026 23:18:36 +0000
Message-ID: <606100.rc5025294124@nixpkgs.nixlore.dev>
In-Reply-To: <606100.rc5025189209@nixpkgs.nixlore.dev>
References: <606100@nixpkgs.nixlore.dev> <606100.rc5025189209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606100#discussion_r5025294124
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231836.QN_jRImOdXdFT-IHF_lmoxH94u4V2KilbRmu1gw1pIc@z>

> diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
> @@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      atk
>      cairo
> -    evolution-data-server-gtk4
> +    (evolution-data-server-gtk4.override { libical = libical_3; })

Evolution-data-server propagates libical (in this case version 4). The package(s) theirfor only finds version 4, which it is not compatible yet. We could also keep evolotuion-data-server on version 3 to not need the overrides but considering it and most of its dependencies already work with version 4 so I opted to just override the ones failing.

https://github.com/NixOS/nixpkgs/blob/0718ff806beb5b7fe52bc8cafabd68d4bd1e2569/pkgs/by-name/ev/evolution-data-server/package.nix#L133-L141
