From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 12:17:28 +0000
Message-ID: <82699.rc392975078@nixpkgs.nixlore.dev>
In-Reply-To: <82699.rc392754513@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.rc392754513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392975078
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet/default.nix b/pkgs/tools/networking/network-manager/applet/default.nix
> @@ -40,7 +71,7 @@ in stdenv.mkDerivation rec {
>      chmod +x meson_post_install.py # patchShebangs requires executable file
>      patchShebangs meson_post_install.py
>  
> -    substituteInPlace src/wireless-security/eap-method.c --subst-var-by NM_APPLET_GSETTINGS ${glib.makeSchemaPath "$lib" name}
> +    substituteInPlace src/wireless-security/eap-method.c --subst-var-by NM_APPLET_GSETTINGS ${glib.makeSchemaPath "$lib" "${pname}-${version}"}

The code itself does not look dead to me but since there is no library any more, we can just rely on `wrapGAppsHook` and drop the patch here.
