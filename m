From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 20:07:05 +0000
Message-ID: <42325.rc197260844@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197260844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    dbus.daemon

I think this would go to `nativeBuildInputs`, as `dbus-run-session` is run by the build platform. Also the binary is not part of `dbus.daemon` but `dbus`.
