From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 18:02:06 +0000
Message-ID: <76779.rc362903895@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362901256@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362901256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362903895
X-GitHub-Login: cab404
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

> Missing `meta` attrs.

Actually I was just thinking that whole this library is telega specific (and certainly not top-level), so added no meta, and no version.
