From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 14:29:10 +0000
Message-ID: <82699.rc393067498@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.50438bd5b158@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.50438bd5b158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r393067498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet/default.nix b/pkgs/tools/networking/network-manager/applet/default.nix
> @@ -1,46 +1,74 @@
> [...]
> +  ];
>  
> -  # Needed for wingpanel-indicator-network and switchboard-plug-network
> -  patches = [ ./hardcode-gsettings.patch ];
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    intltool

https://gitlab.gnome.org/GNOME/network-manager-applet/-/commit/b3c89c31f8f0ee2cc7ae3e094938846813345d57

```suggestion
    gettext
```
