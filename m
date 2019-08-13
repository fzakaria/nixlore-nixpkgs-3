From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libwnck3:_3.30.0_=E2=86=92_3.32.0?=
Date: Tue, 13 Aug 2019 20:57:44 +0000
Message-ID: <66586.rc313609194@nixpkgs.nixlore.dev>
In-Reply-To: <66586.patch.3e47ef979017@nixpkgs.nixlore.dev>
References: <66586@nixpkgs.nixlore.dev> <66586.patch.3e47ef979017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66586#discussion_r313609194
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwnck/3.x.nix b/pkgs/development/libraries/libwnck/3.x.nix
> @@ -1,31 +1,67 @@
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ pkgconfig intltool gobject-introspection ];
> -  propagatedBuildInputs = [ libX11 gtk3 ];
> +  propagatedBuildInputs = [
> +    libX11
> +    gtk3
> +    libstartup_notification

Isn't this `Requires.private`? Isn't `glib` in `Requires` too.
