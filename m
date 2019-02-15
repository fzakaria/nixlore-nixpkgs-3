From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 16:54:35 +0000
Message-ID: <55723.rc257312891@nixpkgs.nixlore.dev>
In-Reply-To: <55723.patch.5a00711ef849@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev> <55723.patch.5a00711ef849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#discussion_r257312891
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  PATH_PREFIX = "${nx-libs}/bin:${xorg.xdpyinfo}/bin:${xorg.xhost}/bin:${xorg.xinit}/bin";
> +
> +  installPhase = ''
> +    install -D x11docker "$out/bin/x11docker";
> +    #install -D x11docker-gui "$out/bin/x11docker-gui";
> +    wrapProgram "$out/bin/x11docker" --prefix PATH : "${PATH_PREFIX}"
> +    #wrapProgram "$out/bin/x11docker-gui" --prefix PATH : "${PATH_PREFIX}"
> +    # GUI disabled because of missing `kaptain` dependency

@Ma27 I think this is what you wanted right?
