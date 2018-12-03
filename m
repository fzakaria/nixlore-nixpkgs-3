From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsniff: init at 2.4b1
Date: Mon, 03 Dec 2018 08:54:16 +0000
Message-ID: <51418.rc238182783@nixpkgs.nixlore.dev>
In-Reply-To: <51418.patch.0a91d7013406@nixpkgs.nixlore.dev>
References: <51418@nixpkgs.nixlore.dev> <51418.patch.0a91d7013406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51418#discussion_r238182783
X-GitHub-Login: 7c6f434c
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

Is it worth it to do all the symlink dance instead of just force-passing an extra `-I` and biting the relatively small closure bloat?
