From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Tue, 22 Oct 2019 02:19:34 +0000
Message-ID: <71575.rc337311169@nixpkgs.nixlore.dev>
In-Reply-To: <71575.patch.8cf8f83d4e35@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev> <71575.patch.8cf8f83d4e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#discussion_r337311169
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig removeReferencesTo ];
>  
>    buildInputs = [ zlib libjpeg libpng libtiff libusb gnutls libpaper ]
> -    ++ optionals stdenv.isLinux [ avahi pam dbus systemd acl ]
> +    ++ optionals stdenv.isLinux [ avahi pam dbus acl ]
> +    # systemd can only be compiled when not using musl
> +    ++ optional (stdenv.isLinux && !stdenv.hostPlatform.isMusl) systemd

Same comment as https://github.com/NixOS/nixpkgs/pull/71563#discussion_r337311093
