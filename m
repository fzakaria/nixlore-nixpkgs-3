From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn plugins: use absolute paths to configuration gui
Date: Sun, 23 Sep 2018 11:00:52 +0000
Message-ID: <47212.rc219695035@nixpkgs.nixlore.dev>
In-Reply-To: <47212.patch.e09139644bfa@nixpkgs.nixlore.dev>
References: <47212@nixpkgs.nixlore.dev> <47212.patch.e09139644bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47212#discussion_r219695035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/fortisslvpn/default.nix b/pkgs/tools/networking/network-manager/fortisslvpn/default.nix
> @@ -28,6 +28,7 @@ in stdenv.mkDerivation rec {
>      "--without-libnm-glib"
>      "--with-gnome=${if withGnome then "yes" else "no"}"
>      "--localstatedir=/tmp"
> +    "--enable-absolute-paths=yes"

No need to specify yes, it is the default for `--enable-foo` options
