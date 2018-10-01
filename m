From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifdnfc: init at 2016-03-01
Date: Mon, 01 Oct 2018 21:26:57 +0000
Message-ID: <47625.rc221762245@nixpkgs.nixlore.dev>
In-Reply-To: <47625.patch.c24b0a17b13f@nixpkgs.nixlore.dev>
References: <47625@nixpkgs.nixlore.dev> <47625.patch.c24b0a17b13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47625#discussion_r221762245
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ifdnfc/default.nix b/pkgs/tools/security/ifdnfc/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ pcsclite libnfc ];
> +
> +  configureFlags = [ "--prefix=$(out)" ];
> +  makeFlags = [ "DESTDIR=/" "usbdropdir=$(out)/pcsc/drivers" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "PC/SC IFD Handler based on libnfc";
> +    long_description =

`longDescription` to fix eval error
