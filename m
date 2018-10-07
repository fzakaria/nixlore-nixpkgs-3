From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 10:49:06 +0000
Message-ID: <47979.rc223208613@nixpkgs.nixlore.dev>
In-Reply-To: <47979.rc223193623@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.rc223193623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223208613
X-GitHub-Login: pacien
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

I added the comment.
