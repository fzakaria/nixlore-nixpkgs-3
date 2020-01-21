From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 21 Jan 2020 19:37:21 +0000
Message-ID: <72029.rc369202534@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r369202534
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

I'm concerned about this:
To use it in application's configuration the PKCS#11 shared library should *really* be symlinked somewhere out of the Nix store. Does it make sense to do that as part of the activation script, and is there a better location?
Of course, you can turn the symlinking off.
