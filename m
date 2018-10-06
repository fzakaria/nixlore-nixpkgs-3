From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sat, 06 Oct 2018 20:57:58 +0000
Message-ID: <47979.rc223193623@nixpkgs.nixlore.dev>
In-Reply-To: <47979.patch.6cc84ed1e484@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.patch.6cc84ed1e484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223193623
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installFlags = [ "PREFIX=$(out)" ];
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ makeWrapper gtk3 librsvg ];
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/howl \
> +      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"

What does this do and why? A comment would be helpful here.
