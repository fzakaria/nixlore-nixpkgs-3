From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv: Don't put man pages into `doc` outputs
Date: Sun, 06 Aug 2017 09:23:29 +0000
Message-ID: <27424.rc131538380@nixpkgs.nixlore.dev>
In-Reply-To: <27424.patch.ebdbc08583fe@nixpkgs.nixlore.dev>
References: <27424@nixpkgs.nixlore.dev> <27424.patch.ebdbc08583fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27424#discussion_r131538380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -187,7 +187,7 @@ in
>    };
>  
>    libXi = attrs: attrs // {
> -    outputs = [ "out" "dev" "doc" ];
> +    outputs = [ "out" "dev" "devdoc" ];

This doesn't seem ideal.  Now `libXi.out` has additional 300k in `share/doc/libXi`.
