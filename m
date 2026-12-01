From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 19:12:40 +0000
Message-ID: <595970.rc4759509557@nixpkgs.nixlore.dev>
In-Reply-To: <595970.rc4758380346@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.rc4758380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4759509557
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201191240.93cuHLG77siAJpyTQZ0KdZZfIJMGeG795RRYMgQ1Cro@z>

> diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
> @@ -51,6 +56,30 @@ let
>      ];
>    };
>  
> +  # The Darwin zip is a fixed-output derivation for aarch64-darwin, which a Linux
> +  # builder cannot build, so its hash is prefetched and written in directly

Currently I updated the comment, but it might be my misunderstanding for intentions behind `_experimental-update-script-combinators`.

The zip itself can be fetched from Linux. FMPOV the problem is how `nix-update` gets its hash: it evaluates the package for the target system, so for Darwin the fetchurl derivation has `system = aarch64-darwin` and a Linux builder refuses to build it; that's what broke the bot run:

> "Required system: aarch64-darwin, Current system: x86_64-linux"
