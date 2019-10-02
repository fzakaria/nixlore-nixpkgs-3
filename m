From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Wed, 02 Oct 2019 14:18:40 +0000
Message-ID: <70177.rc330576344@nixpkgs.nixlore.dev>
In-Reply-To: <70177.rc330510786@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.rc330510786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r330576344
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      basename=$(basename "$f" .svg)
> +      hexcodes+=(''${basename//-/ })
> +      filename=$(basename "$f");
> +      cp "./color/svg/$filename" "./font/tmp-color/$filename"
> +      cp "./black/svg/$filename" "./font/tmp-black/$filename"
> +    done
> +
> +    hexcodes=($(uniq<<<"$hexcodes"))

Oops, yeah, thanks for the fix, I'll cherry pick your commit shortly.

The weird thing is that both your version and mine do work for me. Probably because that part only handles missing glyphs.

I tested it on Firefox, one of the few programs that support color fonts. Install the font then go to about:config and set `font.name-list.emoji` to `OpenMoji`. Here's the result:

![2019-10-02-152635_957x419_scrot](https://user-images.githubusercontent.com/8182846/66051877-2809f980-e51f-11e9-93f1-9bd4fae74111.png)

A bit glitchy on some glyphs, but it works!

---

I think the hypenated pairs mean that the emoji is for a ligature between the two glyphs. For example 🇮 (REGIONAL INDICATOR SYMBOL LETTER I) + 🇹 (REGIONAL INDICATOR SYMBOL LETTER T) = 🇮🇹 (italian flag) (try to copy this text and delete the space between the two letters: 🇮 🇹)
