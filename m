From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: fix startup crash on 26.2.x
Date: Wed, 16 Dec 2026 20:05:18 +0000
Message-ID: <602300.rc4952409608@nixpkgs.nixlore.dev>
In-Reply-To: <602300.patch.1d83f81f8b32@nixpkgs.nixlore.dev>
References: <602300@nixpkgs.nixlore.dev> <602300.patch.1d83f81f8b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602300#discussion_r4952409608
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -96,6 +96,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    dontUnpack = true;
> +  dontAutoPatchelf = true;
> +  dontStrip = true;

is preserving symbols necessary?
