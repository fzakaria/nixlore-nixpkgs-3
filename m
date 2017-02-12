From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Sun, 12 Feb 2017 07:42:29 +0000
Message-ID: <22581.rc100685403@nixpkgs.nixlore.dev>
In-Reply-To: <22581.rc100685324@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev> <22581.rc100685324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#discussion_r100685403
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,30 +1,33 @@
> [...]
> -  preConfigure = "./autogen.sh";
> +  buildInputs = [ cmake libusb1 ];
> +  patchPhase = ''
> +sed -i 's@/etc/udev/rules.d@$ENV{out}/etc/udev/rules.d@' CMakeLists.txt
> +sed -i 's@/etc/modprobe.d@$ENV{out}/etc/modprobe.d@' CMakeLists.txt
> +'';
> +  preInstall = ''
> +mkdir -p $out/etc/udev/rules.d

Um, is it possible to do the change directly here without touching my local repo?
