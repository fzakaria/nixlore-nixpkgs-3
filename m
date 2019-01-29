From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: fix FC_ARCHITECTURE to match use elsewhere
Date: Tue, 29 Jan 2019 12:19:20 +0000
Message-ID: <54733.rc251808799@nixpkgs.nixlore.dev>
In-Reply-To: <54733.patch.5c9ff33c0ad7@nixpkgs.nixlore.dev>
References: <54733@nixpkgs.nixlore.dev> <54733.patch.5c9ff33c0ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54733#discussion_r251808799
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/fc-arch.nix b/pkgs/development/libraries/fontconfig/fc-arch.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let
> +  cpu = platform.parsed.cpu;
> +  endian = {
> +    littleEndian = "le";
> +    bigEndian = "be";
> +  }."${cpu.significantByte.name}" or (throw "unhandled endianness");
> +  FC_ARCHITECTURE = endian + (toString cpu.bits);

... Yes, indeed.  Not sure there's a good way to do this then, without adding double alignment to our platform information? Hmm...
