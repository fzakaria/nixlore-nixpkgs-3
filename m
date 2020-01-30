From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Thu, 30 Jan 2020 13:17:00 +0000
Message-ID: <72029.rc372940587@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc369202534@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc369202534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r372940587
X-GitHub-Login: infinisil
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

Hmm I see. Okay then I think we can put this library into `environment.systemPackages` such that it's exposed at `/run/current-system/sw/lib/libtmp2_pkcs11.so`, and then drop the `librarySymlink` option because there shouldn't be a problem with always having it.
