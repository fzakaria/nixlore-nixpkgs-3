From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openntpd: fix constraints feature on NixOS
Date: Mon, 30 Oct 2017 20:49:47 +0000
Message-ID: <30987.rc147830595@nixpkgs.nixlore.dev>
In-Reply-To: <30987.rc147817313@nixpkgs.nixlore.dev>
References: <30987@nixpkgs.nixlore.dev> <30987.rc147817313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30987#discussion_r147830595
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openntpd/default.nix b/pkgs/tools/networking/openntpd/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>      "--with-privsep-user=${privsepUser}"
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
> +    "--with-cacert=/etc/ssl/certs/ca-certificates.crt"

I don't believe it would, because the `cacerts` package contains a fixed set of standard certificates, but other operating systems may have a different set of certificates, and the user may even have added (or removed) their own certificates to the ones that came with their operating system.
