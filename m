From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/usbguard: create package and module
Date: Fri, 18 Aug 2017 21:14:18 +0000
Message-ID: <28363.rc134056953@nixpkgs.nixlore.dev>
In-Reply-To: <28363.rc133888721@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev> <28363.rc133888721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363#discussion_r134056953
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ++ (lib.optional (libsodium != null) "--with-crypto-library=sodium");
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "The USBGuard software framework helps to protect your computer against BadUSB.";
> +    homepage = "https://dkopecek.github.io/usbguard/";
> +    license = licenses.gpl2;

can you add yourself as a maintainer then to `maintainers.nix` and add a reference here?
