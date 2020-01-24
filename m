From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 24 Jan 2020 12:00:03 +0000
Message-ID: <72029.rc370600104@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc369202534@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc369202534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r370600104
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

For instance, when you want to use the PKCS#11 module for SSH, you'd put this in your config:
```
Host *
        PKCS11Provider /run/libtpm2_pkcs11.so
```
It would be very annoying to put an everchanging path from the nix store in there. I'd much rather use this module, which conveniently symlinks the current nixpkgs' version somewhere. Do you know of a better way to do this?
