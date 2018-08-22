From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Wed, 22 Aug 2018 15:54:09 +0000
Message-ID: <45340.rc212010037@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc212009161@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc212009161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r212010037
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

And just curious about why this flag is needed, but I haven't read through the discussion/your website yet so apologies if all this has been addressed.
