From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Thu, 20 Sep 2018 21:52:00 +0000
Message-ID: <47009.rc219329193@nixpkgs.nixlore.dev>
In-Reply-To: <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev> <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#discussion_r219329193
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
> @@ -0,0 +1,51 @@
> [...]
> +, stdenv
> +, utillinux
> +}:
> +
> +let
> +  openrazerSrc = import ./src.nix;
> +
> +  razermountPATH = stdenv.lib.makeBinPath [ coreutils ];

This doesn't seem to be used.
