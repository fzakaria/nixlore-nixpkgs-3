From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 21:38:15 +0000
Message-ID: <46779.rc218236799@nixpkgs.nixlore.dev>
In-Reply-To: <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev> <46779.patch.dee2dab7c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#discussion_r218236799
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${m17n_lib}/lib")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://mike-fabian.github.io/ibus-typing-booster/;
> +    license = licenses.gpl2;

[Seems to be](https://github.com/mike-fabian/ibus-typing-booster/blob/master/LICENSE) licensed under `gpl3Plus`.
