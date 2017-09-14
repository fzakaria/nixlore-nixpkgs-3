From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (pass): Add tomb plugin
Date: Thu, 14 Sep 2017 08:17:41 +0000
Message-ID: <29307.rc138825576@nixpkgs.nixlore.dev>
In-Reply-To: <29307.rc138747803@nixpkgs.nixlore.dev>
References: <29307@nixpkgs.nixlore.dev> <29307.rc138747803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29307#discussion_r138825576
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -18,8 +19,12 @@ let
> [...]
> -    { name = "import"; rev = "491935bd275f29ceac2b876b3a288011d1ce31e7"; sha256 = "02mbh05ab8h7kc30hz718d1d1vkjz43b96c7p0xnd92610d2q66q"; }
> -    { name = "update"; rev = "cf576c9036fd18efb9ed29e0e9f811207b556fde"; sha256 = "1hhbrg6a2walrvla6q4cd3pgrqbcrf9brzjkb748735shxfn52hd"; }
> +    { name = "import";
> +      rev = "491935bd275f29ceac2b876b3a288011d1ce31e7"; sha256 = "02mbh05ab8h7kc30hz718d1d1vkjz43b96c7p0xnd92610d2q66q"; }
> +    { name = "update";
> +      rev = "cf576c9036fd18efb9ed29e0e9f811207b556fde"; sha256 = "1hhbrg6a2walrvla6q4cd3pgrqbcrf9brzjkb748735shxfn52hd"; }
> +    { name = "tomb";
> +      rev = "3368134898a42c1b758fabac625ec240e125c6be"; sha256 = "0qqmxfg4w3r088qhlkhs44036mya82vjflsjjhw2hk8y0wd2i6ds"; }

I agree that all those plugins will probably not be used by everyone but, as there is already 2 plugins in the package, I thought that adding a third one will not hurt. Also, correct me if I am wrong, but it seems that it is not possible to add plugin afterwards, so it has to be in the pass package.

Maybe we can add an option to the package for the the user to selected the wanted plugins?
