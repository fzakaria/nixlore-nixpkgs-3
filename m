From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-globalprotect: init at 7.08
Date: Tue, 13 Nov 2018 10:56:12 +0000
Message-ID: <49927.rc232988603@nixpkgs.nixlore.dev>
In-Reply-To: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev> <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927#discussion_r232988603
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect-globalprotect/default.nix b/pkgs/tools/networking/openconnect-globalprotect/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  configureFlags = [
> +    "--with-vpnc-script=${vpnc}/etc/vpnc/vpnc-script"
> +    "--disable-nls"
> +    "--without-openssl-version-check"
> +  ];
> +
> +  nativeBuildInputs = [ autoconf automake pkgconfig libtool ];
> +  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];

Some of these seem very surprising to me. Why is zlib propagated for example? What's it needed by?
