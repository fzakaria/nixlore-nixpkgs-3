From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hakuneko: 1.4.2 -> 5.0.8
Date: Mon, 13 Jan 2020 17:16:25 +0000
Message-ID: <77552.rc365924518@nixpkgs.nixlore.dev>
In-Reply-To: <77552.patch.c095386b46d6@nixpkgs.nixlore.dev>
References: <77552@nixpkgs.nixlore.dev> <77552.patch.c095386b46d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77552#discussion_r365924518
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
> @@ -1,28 +1,89 @@
> [...]
> +    inherit pname version meta;
> +
> +    src = fetchurl {
> +      url = "https://github.com/manga-download/hakuneko/releases/download/v${version}/hakuneko-desktop_${version}_linux_amd64.deb";
> +      sha256 = "924df1d7a0ab54b918529165317e4428b423c9045548d1e36bd634914f7957f0";
> +    };
> +
> +    desktopItem = makeDesktopItem {

I would move this outside the derivation since it's not a standard attribute.
