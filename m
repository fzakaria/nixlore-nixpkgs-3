From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Wed, 06 Mar 2019 17:36:02 +0000
Message-ID: <56969.rc263053507@nixpkgs.nixlore.dev>
In-Reply-To: <56969.rc263045601@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev> <56969.rc263045601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#discussion_r263053507
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -89,15 +99,27 @@ stdenv.mkDerivation rec {
> [...]
>           "--enable-nm"
> -         "--with-nm-ca-dir=/etc/ssl/certs"
> +         "--with-nm-ca-dir=/etc/ssl/certs" ]
> +    # Taken from: https://wiki.strongswan.org/projects/strongswan/wiki/MacOSX
> +    ++ optionals stdenv.isDarwin [
> +      "--disable-systemd"
> +      "--disable-xauth-pam"
> +      "--disable-dependency-tracking"  # from homebrew

Ok, removing. Thanks for catching it.
