From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfda: init at 0.2.1
Date: Wed, 06 Nov 2019 13:01:53 +0000
Message-ID: <72875.rc343081248@nixpkgs.nixlore.dev>
In-Reply-To: <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
References: <72875@nixpkgs.nixlore.dev> <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72875#discussion_r343081248
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/pyfda/default.nix b/pkgs/applications/science/misc/pyfda/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "'pyfdax_no_term = pyfda.pyfdax:main'," ""
> +
> +    substituteInPlace pyfda/tests/test_fixpoint_helpers.py \
> +      --replace "from migen import" "from nmigen.compat import"
> +    substituteInPlace pyfda/fixpoint_widgets/fir_df.py \
> +      --replace "from migen import" "from nmigen.compat import"
> +    substituteInPlace pyfda/fixpoint_widgets/fir_df.py \

```suggestion
```
You can just chain it to the other command, if it's the same file.
However, you make so many changes, it would probably be better to write a patch and add it to `patches = [ ./your-patch.patch ];`.
Because `substituteInPlace` will not fail if the source file has changed to something incompatible; it just prints a warning.
