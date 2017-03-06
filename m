From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: init at 2016
Date: Mon, 06 Mar 2017 22:16:12 +0000
Message-ID: <21802.rc104538253@nixpkgs.nixlore.dev>
In-Reply-To: <21802.patch.0f40d2dea322@nixpkgs.nixlore.dev>
References: <21802@nixpkgs.nixlore.dev> <21802.patch.0f40d2dea322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21802#discussion_r104538253
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/latex2html/default.nix b/pkgs/tools/misc/latex2html/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      writing Perl scripts that provide information about class/package
> +      commands.
> +    '';
> +
> +    homepage = "https://www.ctan.org/pkg/latex2html";
> +
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux ++ darwin;

~~Should this be `platforms.all` or `inherit (perl.meta) platforms`?~~

`netpbm.meta.platforms = with stdenv.lib.platforms; linux ++ darwin;`
