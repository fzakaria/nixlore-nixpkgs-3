From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Sun, 08 Sep 2019 08:25:07 +0000
Message-ID: <65069.rc321997279@nixpkgs.nixlore.dev>
In-Reply-To: <65069.patch.d2204ebbb64b@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev> <65069.patch.d2204ebbb64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#discussion_r321997279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/canon-cups-capt/capt.nix b/pkgs/misc/drivers/canon-cups-capt/capt.nix
> @@ -0,0 +1,156 @@
> [...]
> +    pushd cngplp/files
> +      autoreconf -fi
> +      ./autogen.sh
> +    popd
> +  '';
> +
> +  buildPhase = ''
> +    make

Make should be called by default already, you should be able to remove this.
