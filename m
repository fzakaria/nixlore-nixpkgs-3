From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: Add options to specify trusted root certificate and enable image trust management
Date: Thu, 06 Jun 2019 15:53:36 +0000
Message-ID: <52593.rc291253645@nixpkgs.nixlore.dev>
In-Reply-To: <52593.patch.37aa57eb31c8@nixpkgs.nixlore.dev>
References: <52593@nixpkgs.nixlore.dev> <52593.patch.37aa57eb31c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52593#discussion_r291253645
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -27,10 +30,12 @@ stdenv.mkDerivation {
>      [ "ECHO_E_BIN_ECHO=echo" "ECHO_E_BIN_ECHO_E=echo" # No /bin/echo here.
>        "ISOLINUX_BIN_LIST=${syslinux}/share/syslinux/isolinux.bin"
>        "LDLINUX_C32=${syslinux}/share/syslinux/ldlinux.c32"
> -    ] ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
> +    ] ++ lib.optional (trustedRootCert != null) "TRUST=${trustedRootCert}"
> +      ++ lib.optional (embedScript != null) "EMBED=${embedScript}";

`CERT=` is missing from this list, so you cant embed a cert into the binary
