From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:08:47 +0000
Message-ID: <73149.rc344480319@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344480319
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +, glibcLocales, hwdata, kmod, libtool, makeWrapper, sqlite, perl, doCheck ? true
> +}:
> +stdenv.mkDerivation rec {
> +  name = "rasdaemon";
> +  version = "0.6.4";
> +  src = fetchurl {
> +    url =
> +      "http://www.infradead.org/~mchehab/rasdaemon/rasdaemon-${version}.tar.bz2";

```suggestion
      "https://www.infradead.org/~mchehab/rasdaemon/rasdaemon-${version}.tar.bz2";
```

Why not get it on pagure? There they already have version `0.6.4-2`
