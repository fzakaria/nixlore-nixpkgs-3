From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: update build config
Date: Wed, 03 Jul 2019 17:56:44 +0000
Message-ID: <64241.rc300086887@nixpkgs.nixlore.dev>
In-Reply-To: <64241.patch.bd170cbef6c9@nixpkgs.nixlore.dev>
References: <64241@nixpkgs.nixlore.dev> <64241.patch.bd170cbef6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64241#discussion_r300086887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -10,14 +20,20 @@ stdenv.mkDerivation rec{
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];
> -  buildInputs = [ zlib ]
> -    ++ (if stdenv.isDarwin then [ libossp_uuid CoreFoundation IOKit ] else [ libuuid ]);
> +  buildInputs = [ curl.dev libcap.dev zlib.dev ]

`libcap` should be only included on non-macOS: https://logs.nix.ci/?key=nixos/nixpkgs.64241&attempt_id=bff9eca1-8826-4b1d-9d18-1a3c80d2a2be
