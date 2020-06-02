From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:17:59 +0000
Message-ID: <88767.rc433554841@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc433554401@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc433554401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433554841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    rustc
> +    cargo
> +    glib.dev
> +    gtk3.dev

It would be also nice to have a comment why each of these is required since those are typically libraries, not build tools (e.g. `glib # for glib-mkenums` or `gtk3 # for gtk-update-icon-cache`).
