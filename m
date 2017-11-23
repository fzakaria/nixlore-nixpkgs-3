From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneko: init at 1.2.5
Date: Thu, 23 Nov 2017 02:10:54 +0000
Message-ID: <31956.rc152714456@nixpkgs.nixlore.dev>
In-Reply-To: <31956.patch.ecdc401cc3cc@nixpkgs.nixlore.dev>
References: <31956@nixpkgs.nixlore.dev> <31956.patch.ecdc401cc3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31956#discussion_r152714456
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +          + version + ".tar.gz";
> +    sha256 = "2c2e05f1241e9b76f54475b5577cd4fb6670de058218d04a741a04ebd4a2b22f";
> +  };
> +  buildInputs = [ xorg.imake xorg.gccmakedep x11 ];
> +  imake = xorg.imake;
> +  gccmakedep = xorg.gccmakedep;
> +  
> +  builder = builtins.toFile "builder.sh" ''

instead of creating your own builder, you may want to look at how `pkgs/tools/X11/xbrightness/default.nix` uses `imake`
