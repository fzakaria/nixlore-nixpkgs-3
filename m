From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anomaly-hex: 3.4.0 -> 3.9.1
Date: Wed, 02 Dec 2026 07:38:40 +0000
Message-ID: <595970.rc4766200217@nixpkgs.nixlore.dev>
In-Reply-To: <595970.rc4758380346@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.rc4758380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4766200217
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202073840.bOXk7tTPMc0_3UuXEpImYuR7GPbZ0WU2HOo9M8nMtjo@z>

> diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
> @@ -51,6 +56,30 @@ let
>      ];
>    };
>  
> +  # The Darwin zip is a fixed-output derivation for aarch64-darwin, which a Linux
> +  # builder cannot build, so its hash is prefetched and written in directly

Took me a while to find this: https://github.com/NixOS/nixpkgs/blob/a1f394e07aef7197d3c08d5e0d8691ce485cd34c/pkgs/by-name/go/golden-cheetah-bin/package.nix#L37

Was not aware that darwin could be passed as a subpackage 🔥 
Will test it now and update the commit.
