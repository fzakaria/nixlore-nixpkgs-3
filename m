From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepalived: 1.2.19 -> 1.3.2
Date: Tue, 14 Feb 2017 21:24:20 +0000
Message-ID: <22754.rc101146658@nixpkgs.nixlore.dev>
In-Reply-To: <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
References: <22754@nixpkgs.nixlore.dev> <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22754#discussion_r101146658
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/keepalived/default.nix b/pkgs/tools/networking/keepalived/default.nix
> @@ -1,33 +1,17 @@
> [...]
> -    "--enable-snmp"
> -    "--enable-sha1"
> -  ];
> -
> -  installFlags = [
> -    "sysconfdir=\${out}/etc"
> -  ];
> +  buildInputs = [ openssl pkgconfig ];

pkgconfig should be in nativeBuildInputs.
