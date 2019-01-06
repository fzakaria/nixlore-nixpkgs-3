From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: Add options to specify trusted root certificate and enable image trust management
Date: Sun, 06 Jan 2019 22:17:02 +0000
Message-ID: <52593.rc245524909@nixpkgs.nixlore.dev>
In-Reply-To: <52593.rc243776903@nixpkgs.nixlore.dev>
References: <52593@nixpkgs.nixlore.dev> <52593.rc243776903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52593#discussion_r245524909
X-GitHub-Login: ali-abrar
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

I thought rather than arbitrarily hard-coding certain options while exposing others, it might be better to allow each supported option to be set by the user. I defaulted this option to its previous value (enabled), so there should be no difference from the perspective of current users of this module.
