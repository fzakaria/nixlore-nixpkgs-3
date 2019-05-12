From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Barco clickshare
Date: Sun, 12 May 2019 21:35:44 +0000
Message-ID: <59891.rc283155836@nixpkgs.nixlore.dev>
In-Reply-To: <59891.patch.8b6f54f0070c@nixpkgs.nixlore.dev>
References: <59891@nixpkgs.nixlore.dev> <59891.patch.8b6f54f0070c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59891#discussion_r283155836
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clickshare-csc1/default.nix b/pkgs/applications/video/clickshare-csc1/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +  rpmArch =
> +    if stdenv.hostPlatform.isx86_32 then "i386" else
> +    if stdenv.hostPlatform.isx86_64 then "x86_64" else
> +    throw "unsupported system: ${stdenv.hostPlatform.system}";
> +  inherit usersGroup;
> +  sourceRoot = ".";
> +  postUnpack = builtins.readFile ./post-unpack.sh;

please inline these files.
