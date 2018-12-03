From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsniff: init at 2.4b1
Date: Mon, 03 Dec 2018 10:39:54 +0000
Message-ID: <51418.rc238217425@nixpkgs.nixlore.dev>
In-Reply-To: <51418.rc238182783@nixpkgs.nixlore.dev>
References: <51418@nixpkgs.nixlore.dev> <51418.rc238182783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51418#discussion_r238217425
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dsniff/default.nix b/pkgs/tools/networking/dsniff/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  staticdb = symlinkJoin {
> +    inherit (db) name;
> +    paths = with db.overrideAttrs(old: { dontDisableStatic = true; }); [ out dev ];
> +    postBuild = ''
> +      rm $out/lib/*.so*
> +    '';
> +  };
> +  pcap = symlinkJoin {

The compiler finds libraries just fine, it is the configure script which does strange things by looking at the actual files instead of deferring finding libraries to the compiler.
