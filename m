From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Sun, 12 Feb 2017 07:37:01 +0000
Message-ID: <22581.rc100685323@nixpkgs.nixlore.dev>
In-Reply-To: <22581.patch.3ec8137d3e68@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev> <22581.patch.3ec8137d3e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#discussion_r100685323
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,30 +1,33 @@
> [...]
> +    sha256 = "3e8cba21744d2c38a0557f6835a05189e1b98202931bb0183d22efc462c893dd";
>    };
> 
> -  buildInputs = [ autoconf automake libtool pkgconfig libusb1 ];
> -  preConfigure = "./autogen.sh";
> +  buildInputs = [ cmake libusb1 ];
> +  patchPhase = ''
> +sed -i 's@/etc/udev/rules.d@$ENV{out}/etc/udev/rules.d@' CMakeLists.txt

please indent correctly
