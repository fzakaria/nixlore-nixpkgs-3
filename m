From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 01 Jun 2020 19:10:13 +0000
Message-ID: <88767.rc433433012@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429635301@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429635301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433433012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ninja
> +    pkgconfig
> +    rustc
> +    cargo
> +    glib.dev
> +    gtk3.dev
> +    wayland
> +    gnome3.gnome-desktop

Then gnome-desktop should likely go to `buildInputs`, not `nativeBuildInputs`. You can try to use `strictDeps = true;` to enforce the distinction better.
