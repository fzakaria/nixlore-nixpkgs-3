From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Wed, 02 Oct 2019 12:05:07 +0000
Message-ID: <70177.rc330510786@nixpkgs.nixlore.dev>
In-Reply-To: <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r330510786
X-GitHub-Login: dtzWill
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

This bash reimplementation is broken, unfortunately, but happily it's an easy fix for the issue I noticed.  Here's the resulting commit: 0a5b480de54b71f95eefb77fbbaf795a6734df53 (on my "fork").

This may not be enough, as the resulting color variant isn't color and I'm not sure all the expected glyphs end up included.  But I can imagine reasons my tree is to blame-- do the resulting files work for you? What have you tried them with?
(grabbing the font files provided for the release don't seem to work for me either, which also suggests it's something on my end...)

I had a fear that hexcodes actually needed to include the range of values between the hyphenated pair but offhand I'm not sure whether that's what the javascript this is based on actually does O:).

----

Perhaps we should simply fetch and use the provided generated font files? (assuming they work for folks?)
