From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: init at 6.3.6_1
Date: Fri, 02 Nov 2018 14:55:56 +0000
Message-ID: <49352.rc230402555@nixpkgs.nixlore.dev>
In-Reply-To: <49352.rc230103090@nixpkgs.nixlore.dev>
References: <49352@nixpkgs.nixlore.dev> <49352.rc230103090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49352#discussion_r230402555
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +                               --replace nxplayer.bin nxplayer
> +      done
> +    '';
> +  
> +    preFixup = ''
> +      for i in $out/bin/*; do
> +        if file "$i" | grep ELF > /dev/null; then
> +          patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \

Right you are. :)
