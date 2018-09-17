From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 21:36:12 +0000
Message-ID: <46779.rc218236304@nixpkgs.nixlore.dev>
In-Reply-To: <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev> <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#discussion_r218236304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${m17n_lib}/lib")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://mike-fabian.github.io/ibus-typing-booster/;
> +    license = licenses.gpl2;
> +    description = "ibus-typing-booster is a completion input method for faster typing.";

No need to have the package name in the description. See https://repology.org/metapackage/ibus-typing-booster/information#Summaries for examples.
