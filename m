From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 19:13:54 +0000
Message-ID: <595970.rc4759526575@nixpkgs.nixlore.dev>
In-Reply-To: <595970.rc4758380346@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.rc4758380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4759526575
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201191354.TYLXAPWI_nHOtcr6xkoY5BuaIuBm9MykNWsJAPPdy44@z>

> diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
> @@ -51,6 +56,30 @@ let
>      ];
>    };
>  
> +  # The Darwin zip is a fixed-output derivation for aarch64-darwin, which a Linux
> +  # builder cannot build, so its hash is prefetched and written in directly

I can decouple instead: define the zip as its own fetchurl in the let (so it evaluates and builds with the host's system), expose the Darwin derivation via passthru, and let `nix-update` update it as a subpackage from Linux, with no custom script...
**I haven't verified that nix-update handles that cleanly.**

Should I decouple it, or do you have something better to recommend? 🤔 @SuperSandro2000
