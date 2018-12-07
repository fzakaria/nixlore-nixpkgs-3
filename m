From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Fri, 07 Dec 2018 17:45:32 +0000
Message-ID: <51627.rc239890259@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239890259
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/conmon.nix b/pkgs/applications/virtualization/podman/conmon.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    glib
> +  ];
> +
> +  installPhase = ''
> +    install -D -m 755 bin/conmon $out/bin/conmon

We are writing to the store so we can set `-m555` from the beginning.
