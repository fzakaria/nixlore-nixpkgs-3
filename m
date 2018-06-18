From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Mon, 18 Jun 2018 13:25:20 +0000
Message-ID: <38382.rc196075552@nixpkgs.nixlore.dev>
In-Reply-To: <38382.rc196074001@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev> <38382.rc196074001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#discussion_r196075552
X-GitHub-Login: lukateras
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

Because it doesn't seem to be available in initrd image, see https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-397757404.
