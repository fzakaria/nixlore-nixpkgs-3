From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:40:48 +0000
Message-ID: <71095.rc334300936@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334298613@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334298613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334300936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,40 +1,67 @@
> [...]
> +assert isList enabledFlavours && enabledFlavours != [];
>  
>  let
>    mkDerivation =
> -    if qt5 != null
> -      then qt5.mkDerivation
> +    if (builtins.elem "qt" enabledFlavours)
> +      then qt.mkDerivation

We do not need it removed. We just want to not need it. Though, maybe we can get away without the debug stuff.
