From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 12:04:01 +0000
Message-ID: <50873.rc235701587@nixpkgs.nixlore.dev>
In-Reply-To: <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235701587
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -1,36 +1,38 @@
> [...]
> +utillinux, openisns, openssl, kmod, perl, systemd, pkgconf }:
> +
>  stdenv.mkDerivation rec {
>    name = "open-iscsi-${version}";
> -  version = "2.0-873-${stdenv.lib.substring 0 7 src.rev}";
> +  version = "2.0-877";
> +
> +  buildInputs = [ automake autoconf libtool gettext utillinux openisns.lib openssl kmod perl systemd pkgconf ];

```suggestion
  nativeBuildInputs = [ autoconf automake gettext libtool perl pkgconf ];
  buildInputs = [ kmod openisns.lib openssl systemd utillinux ];
```
