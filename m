From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Sun, 11 Nov 2018 23:40:28 +0000
Message-ID: <50242.rc232510606@nixpkgs.nixlore.dev>
In-Reply-To: <50242.rc232503715@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev> <50242.rc232503715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#discussion_r232510606
X-GitHub-Login: tathougies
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

Er.. yeah, that makes sense. You can see my debugging process in this PR :)
