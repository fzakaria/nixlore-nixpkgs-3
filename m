From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openntpd: fix constraints feature on NixOS
Date: Mon, 30 Oct 2017 19:59:32 +0000
Message-ID: <30987.rc147817313@nixpkgs.nixlore.dev>
In-Reply-To: <30987.patch.f7616c4f5e2c@nixpkgs.nixlore.dev>
References: <30987@nixpkgs.nixlore.dev> <30987.patch.f7616c4f5e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30987#discussion_r147817313
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openntpd/default.nix b/pkgs/tools/networking/openntpd/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>      "--with-privsep-user=${privsepUser}"
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
> +    "--with-cacert=/etc/ssl/certs/ca-certificates.crt"

Could you test and see if this still works with `"${cacerts}/etc/ssl/certs/ca-bundle.crt"`. That would solve the problem on other operating systems.
