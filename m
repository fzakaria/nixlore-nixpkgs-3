From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Tue, 24 Dec 2019 23:46:42 +0000
Message-ID: <73885.rc361232845@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r361232845
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mv src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}
> +  '';
> +
> +  meta = {
> +    description = "Full color keyboard driver for tuxedo computers laptops";
> +    homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ stdenv.lib.maintainers.blanky0230 ];

License is missing
