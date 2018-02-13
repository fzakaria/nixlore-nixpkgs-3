From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpica-tools: init at 20180209
Date: Tue, 13 Feb 2018 22:58:38 +0000
Message-ID: <34883.rc168030282@nixpkgs.nixlore.dev>
In-Reply-To: <34883.patch.2be15709635a@nixpkgs.nixlore.dev>
References: <34883@nixpkgs.nixlore.dev> <34883.patch.2be15709635a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34883#discussion_r168030282
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "1rpdfwa4vwnvyxdp9ygqjckmabc3s8kyg3jyq4n4f0rhr1zl4zy5";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-O3";
> +
> +  enableParallelBuilding = true;
> +
> +  buildFlags = stdenv.lib.concatStringsSep " " [

Not hugely important, but is `concatStringsSep` really necessary? I'd expect it to end up being exported into the builder environment as a space separated string anyways.
