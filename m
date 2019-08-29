From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-viewer: remove unused packages
Date: Thu, 29 Aug 2019 11:23:14 +0000
Message-ID: <67177.rc319016721@nixpkgs.nixlore.dev>
In-Reply-To: <67177.rc316132339@nixpkgs.nixlore.dev>
References: <67177@nixpkgs.nixlore.dev> <67177.rc316132339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67177#discussion_r319016721
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt-glib/default.nix b/pkgs/development/libraries/libvirt-glib/default.nix
> @@ -15,15 +12,8 @@ in stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [
> -    libvirt glib libxml2 intltool libtool yajl nettle libgcrypt
> -    python pygobject2 gobject-introspection libcap_ng numactl libapparmor
> -  ] ++ stdenv.lib.optionals stdenv.isx86_64 [
> -    xen
> -  ];
> -
> -  enableParallelBuilding = true;

I do not know.
Checked without this parameter - the package parallel building.
