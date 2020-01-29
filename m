From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Wed, 29 Jan 2020 19:16:29 +0000
Message-ID: <72029.rc372579301@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc369202534@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc369202534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r372579301
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,172 @@
> [...]
> +    pkcs11 = lib.mkOption {
> +      description = "TPM2 PKCS#11 module support";
> +      type = lib.types.submodule ({
> +        options = {
> +          enable = lib.mkEnableOption "TPM2 PKCS#11 tool in system path and shared library in /run/libtpm2_pkcs11.so";
> +
> +          librarySymlink = lib.mkOption {
> +            description = "symlink the tpm2-pkcs11 shared library to /run/libtpm2_pkcs11.so";

I haven't tested this, but it may be an option. Regardless, the entire point of a PKCS#11 shared library is to be found and used by other applications - dynamically, not during build time. Often, configuration files require a path to the library. I should be exposed somewhere, preferably with a constant path pointing to the latest version. Is that something we support in NixOS, and how should I do this? We don't want to limit ourselfs to programs which happen to expose the configuration option as part of their NixOS module.
