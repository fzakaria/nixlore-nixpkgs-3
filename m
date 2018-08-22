From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Wed, 22 Aug 2018 15:51:42 +0000
Message-ID: <45340.rc212009161@nixpkgs.nixlore.dev>
In-Reply-To: <45340.patch.d6bb7d45162a@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.patch.d6bb7d45162a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r212009161
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -61,11 +61,12 @@ stdenv.mkDerivation rec {
>      configureFlagsArray+=("--syslibdir=$out/lib")
>    '';
>  
> +  CFLAGS="-fstack-protector-strong" + lib.optionalString hostPlatform.isPower " -mlong-double-64";

This isn't the same as only setting CFLAGS during configure-- have you checked the output is identical on x86_64? Hopefully doesn't matter but better safe than sorry....
