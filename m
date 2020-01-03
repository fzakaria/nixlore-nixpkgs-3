From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 17:53:38 +0000
Message-ID: <76779.rc362901256@nixpkgs.nixlore.dev>
In-Reply-To: <76779.patch.35d97161a708@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.patch.35d97161a708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362901256
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix b/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix
> @@ -0,0 +1,34 @@
> [...]
> +      export AM_LIBTOOLFLAGS=" --tag CXX "
> +    '';
> +
> +  enableMultiThreaded = true;
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libopus openssl libpulseaudio alsaLib ];
> +

Missing `meta` attrs.
