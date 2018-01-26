From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing-gtk: explicitly depend on gobjectIntrospection
Date: Fri, 26 Jan 2018 05:34:26 +0000
Message-ID: <34277.rc164036548@nixpkgs.nixlore.dev>
In-Reply-To: <34277.rc164036384@nixpkgs.nixlore.dev>
References: <34277@nixpkgs.nixlore.dev> <34277.rc164036384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34277#discussion_r164036548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17343,7 +17343,8 @@ in {
>  
>      propagatedBuildInputs = with self; [ pkgs.syncthing dateutil pyinotify
>        pkgs.libnotify
> -      (pkgs.librsvg.override { withGTK = true; })
> +      (pkgs.librsvg.override { withGTK = true; enableIntrospection = true; })

Oh, right, it no longer does since https://github.com/NixOS/nixpkgs/issues/32296. But enabling introspection should be still enough.
