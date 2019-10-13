From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:04:07 +0000
Message-ID: <71095.rc334299252@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334299252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,40 +1,67 @@
> [...]
>    '';
>  
>    patches = [
>      ./autoconf-ar.patch
> -  ] ++ lib.optionals (gtk2 != null) [
> +  ] ++ optionals (elem "gtk2" enabledFlavours) [
>      (fetchpatch {
>        url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/"

Can you make this a single string?
