From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perkeep: 20170505 -> 0.10.1
Date: Mon, 23 Jul 2018 13:34:24 +0000
Message-ID: <43840.rc204401992@nixpkgs.nixlore.dev>
In-Reply-To: <43840.rc204216277@nixpkgs.nixlore.dev>
References: <43840@nixpkgs.nixlore.dev> <43840.rc204216277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43840#discussion_r204401992
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
> @@ -1,72 +1,32 @@
> [...]
> -    substituteInPlace ./make.go \
> -      --replace "goVersionMinor  = '8'" "goVersionMinor  = '9'" \
> -      --replace "gopherJSGoMinor = '8'" "gopherJSGoMinor = '9'"
> -  '';
> +  goPackagePath = "perkeep.org";
>  
> -  buildInputs = [ git go ];
> +  buildInputs = [ go ];

Use `buildGo110Package` instead of `buildGoPackage` for example
