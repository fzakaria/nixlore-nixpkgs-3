From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Mon, 01 Jul 2019 14:25:21 +0000
Message-ID: <63843.rc299068493@nixpkgs.nixlore.dev>
In-Reply-To: <63843.rc298251241@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.rc298251241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r299068493
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    # Fix xkeyboard config path for Qt
> +    for path in mathematica Mathematica; do
> +      sed -i -e "2iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"\n" $path
> +    done
> +  '';
> +
> +  preFixup = ''

To elaborate on the last comment, here are the observations after some investigations:

1. The source code of MPSS is broken down into many modules, with `mpss-coi` being one of them, and some modules depend on others. To successfully build `mpss-coi`, which Mathematica requires, it is necessary to install `mpss-metadata` and `libscif` at least. I have not yet successfully built `mpss-coi`, so I'm unsure what the whole list contains.

1. It is said in the document that at least one Intel(R) Xeon Phi(TM) coprocessor is necessary to install MPSS, so even if I manage to build `mpss-coi` successfully, I will not be able to verify if the result is working (I don't have such hardware).

Here are some proposals:

1. Keep the good old `installPhase`, because it works.

1. Use `autoPatchelfHook`, but do it manually (i.e., setting `dontAutoPatchelf` to `true`), and keep files that require such complex dependencies temporarily out. Or better, add some options for future updates.

1. Package the dependencies anyway, and find somebody verifying that the result is working. There are some uncertainties here.

I personally prefer the second proposal, because it requires minimal effort to provide a working installation, and makes things left undone clear. How do you think?
