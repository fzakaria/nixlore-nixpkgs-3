From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Mon, 18 Jun 2018 13:20:23 +0000
Message-ID: <38382.rc196074001@nixpkgs.nixlore.dev>
In-Reply-To: <38382.patch.397f5c37df02@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev> <38382.patch.397f5c37df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#discussion_r196074001
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -1,23 +1,27 @@
> [...]
>    };
>  
> -  configureFlags = [ "--enable-cryptsetup-reencrypt" "--with-crypto_backend=openssl" ]
> -                ++ stdenv.lib.optional enablePython "--enable-python";
> +  NIX_LDFLAGS = "-lgcc_s";
> +
> +  configureFlags = [
> +    "--disable-kernel_crypto"

Why disable kernel crypto? I tried and cryptsetup builds fine without this flag.
