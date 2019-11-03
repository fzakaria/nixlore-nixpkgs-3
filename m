From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:27:11 +0000
Message-ID: <72714.rc341857274@nixpkgs.nixlore.dev>
In-Reply-To: <72714.rc341856260@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.rc341856260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341857274
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/kernel 
> +    cp arch/x86/boot/bzImage $out/kernel
> +    cp .config $out/kernel
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Smallest possible linux kernel for KVM";
> +    longDescription = ''

Well any package at the beginning is for "oneself". Hopefully it will be useful for others for any project that needs a simple kernel for VM's. As mentioned in the description this is an enabler for another project I am working on, but atm did not want to disclose too much. The build will be important to make the acceptance of the project smooth.
