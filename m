From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv: Don't put man pages into `doc` outputs
Date: Sun, 06 Aug 2017 09:29:18 +0000
Message-ID: <27424.rc131538465@nixpkgs.nixlore.dev>
In-Reply-To: <27424.rc131538380@nixpkgs.nixlore.dev>
References: <27424@nixpkgs.nixlore.dev> <27424.rc131538380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27424#discussion_r131538465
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

The same applies to the other two packages.  I suppose we could move all of those into a single output, as they seem of similar "character".

I'm still not really convinced that `devdoc` in general was a good idea (of mine); maybe there's some better way, but it doesn't seem too important anyway.
