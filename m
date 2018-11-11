From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Sun, 11 Nov 2018 20:45:38 +0000
Message-ID: <50242.rc232503715@nixpkgs.nixlore.dev>
In-Reply-To: <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev> <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#discussion_r232503715
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
> @@ -12,16 +23,28 @@ stdenv.mkDerivation rec {
> [...]
> +  NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
> +    ["-Wno-error"] ++
> +    lib.optionals stdenv.hostPlatform.isMusl [
> +      "-D__THROW="
> +      "-Du_int8_t=uint8_t"
> +      "-Du_int32_t=uint32_t"
> +    ] ++
> +    lib.optional enableDebug "-g3"

We don't want this. This is something that you would set globally. You can use keepDebugInfo for this purpose:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/adapters.nix#L157-L165
