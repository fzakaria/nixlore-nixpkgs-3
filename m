From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.1.12 -> 1.1.13
Date: Mon, 13 Jan 2020 20:12:08 +0000
Message-ID: <77498.rc366005092@nixpkgs.nixlore.dev>
In-Reply-To: <77498.patch.db5ba444ef19@nixpkgs.nixlore.dev>
References: <77498@nixpkgs.nixlore.dev> <77498.patch.db5ba444ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77498#discussion_r366005092
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -39,8 +39,9 @@ stdenv.mkDerivation rec {
>      "--disable-offline-update"
>      "--localstatedir=/var"
>      "--sysconfdir=/etc"
> -    "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
> -    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system/"
> +    "--with-dbus-sys=${placeholder "out"}/etc/dbus-1/system.d"

```suggestion
    "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
```

the other dir is deprecated
