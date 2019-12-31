From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Tue, 31 Dec 2019 15:26:20 +0000
Message-ID: <73885.rc362233984@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r362233984
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace Makefile --replace '/lib/modules/' "${kernel.dev}/lib/modules/"
> +    substituteInPlace Makefile --replace '$(shell uname -r)' "${kernel.modDirVersion}"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
> +    mv src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}

cc @zimbatm Sorry to bother you again :) Do you have an idea how this could be solved more elegantly? I'm a bit stuck here again.
