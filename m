From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:15:19 +0000
Message-ID: <48829.rc227485797@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.d9695cb80d9c@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.d9695cb80d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227485797
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,40 +1,63 @@
> [...]
> +    enableParallelBuilding = true;
> +
> +    cmakeFlags = "-DVERSION=${version} -DLD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:";
> +    mesonFlags = "-Dsway-version=${version}";
> +
> +    meta = with stdenv.lib; {
> +      description = "i3-compatible window manager for Wayland";
> +      homepage    = http://swaywm.org;

You can also replace this link with https://swaywm.org/ if you want ;)
