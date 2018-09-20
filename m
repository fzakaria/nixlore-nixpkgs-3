From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Thu, 20 Sep 2018 21:42:25 +0000
Message-ID: <47009.rc219326942@nixpkgs.nixlore.dev>
In-Reply-To: <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev> <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#discussion_r219326942
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --replace "PATH='/sbin:/bin:/usr/sbin:/usr/bin'" ""
> +  '';
> +
> +  meta = {
> +    description = "An entirely open source driver and user-space daemon that allows you to manage your Razer peripherals on GNU/Linux";
> +    homepage = https://openrazer.github.io/;
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = [ stdenv.maintainers.roelvandijk ];

This should be `stdenv.lib.maintainers.roelvandijk` (note the evaluation error reported by ofborg). Better yet place a `with stdenv.lib;` after the `meta = ` so that you don't need to repeat yourself.
