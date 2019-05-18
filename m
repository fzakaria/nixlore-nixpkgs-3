From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanji-stroke-order-font: init at 4.002
Date: Sat, 18 May 2019 08:24:26 +0000
Message-ID: <61659.rc285333969@nixpkgs.nixlore.dev>
In-Reply-To: <61659.patch.52dca1c459b2@nixpkgs.nixlore.dev>
References: <61659@nixpkgs.nixlore.dev> <61659.patch.52dca1c459b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61659#discussion_r285333969
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanji-stroke-order-font/default.nix b/pkgs/data/fonts/kanji-stroke-order-font/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    unzip -j $downloadedFile \*.txt -d $out/share/doc/kanji-stroke-order
> +  '';
> +
> +  sha256 = "194ylkx5p7r1461wnnd3hisv5dz1xl07fyxmg8gv47zcwvdmwkc0";
> +
> +  meta = with stdenv.lib; {
> +    description = "Font containing stroke order diagrams for over 6500 kanji, 180 kana and other characters";
> +    homepage = https://sites.google.com/site/nihilistorguk/;

HInt: We're probably going to deprecate unquoted URL syntax if RFC 45 is approved.
```suggestion
    homepage = "https://sites.google.com/site/nihilistorguk/";
```
