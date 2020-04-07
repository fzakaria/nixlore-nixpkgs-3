From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: init at 1.0.1
Date: Tue, 07 Apr 2020 02:36:37 +0000
Message-ID: <83163.rc404501912@nixpkgs.nixlore.dev>
In-Reply-To: <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
References: <83163@nixpkgs.nixlore.dev> <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83163#discussion_r404501912
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shortwave/default.nix b/pkgs/applications/audio/shortwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    sha256 = "13lhlh75vw02vkcknl4nvy0yvpdf0qx811mmyja8bzs4rj1j9kr8";
> +  };
> +
> +  cargoSha256 = "0aph5z54a6i5p8ga5ghhx1c9hjc8zdw5pkv9inmanca0bq3hkdlh";
> +
> +  nativeBuildInputs = [
> +    cargo desktop-file-utils gettext glib meson ninja pkgconfig

```suggestion
    cargo desktop-file-utils gettext meson ninja pkgconfig
    glib # for glib-compile-schemas
```
