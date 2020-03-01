From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sun, 01 Mar 2020 06:17:41 +0000
Message-ID: <81317.rc386080723@nixpkgs.nixlore.dev>
In-Reply-To: <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev> <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#discussion_r386080723
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -64,17 +65,29 @@ common =
> [...]
>              chmod u+w $out/lib/*.so.*
>              patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib $out/lib/libboost_thread.so.*
>            ''}
> -        '' else ''
> -          configureFlagsArray+=(BDW_GC_LIBS="-lgc -lgccpp")
> -        '';
> +        '' +
> +	# For Nix-2.3, patch around an issue where the Nix configure step pulls in the

same as above.
