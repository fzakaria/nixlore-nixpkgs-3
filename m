From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: Add options to specify trusted root certificate and enable image trust management
Date: Sun, 23 Dec 2018 21:53:35 +0000
Message-ID: <52593.rc243776903@nixpkgs.nixlore.dev>
In-Reply-To: <52593.patch.37aa57eb31c8@nixpkgs.nixlore.dev>
References: <52593@nixpkgs.nixlore.dev> <52593.patch.37aa57eb31c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52593#discussion_r243776903
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -27,10 +30,12 @@ stdenv.mkDerivation {
> [...]
>        "LDLINUX_C32=${syslinux}/share/syslinux/ldlinux.c32"
> -    ] ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
> +    ] ++ lib.optional (trustedRootCert != null) "TRUST=${trustedRootCert}"
> +      ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
>  
>  
> -  enabledOptions = [ "DOWNLOAD_PROTO_HTTPS" ];
> +  enabledOptions = lib.optional optionDownloadProtoHttps "DOWNLOAD_PROTO_HTTPS"

Hmm why add an option for it?
