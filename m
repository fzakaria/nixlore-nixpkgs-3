From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (pass): Add tomb plugin
Date: Thu, 14 Sep 2017 12:30:12 +0000
Message-ID: <29307.rc138878515@nixpkgs.nixlore.dev>
In-Reply-To: <29307.rc138747803@nixpkgs.nixlore.dev>
References: <29307@nixpkgs.nixlore.dev> <29307.rc138747803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29307#discussion_r138878515
X-GitHub-Login: Mic92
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

I think they were just added by default for simplicity. But now as we get plugins with additional dependencies, it starts to make sense to rework this part.
