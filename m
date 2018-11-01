From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: init at 6.3.6_1
Date: Thu, 01 Nov 2018 16:19:50 +0000
Message-ID: <49352.rc230103090@nixpkgs.nixlore.dev>
In-Reply-To: <49352.patch.06acfb853fb6@nixpkgs.nixlore.dev>
References: <49352@nixpkgs.nixlore.dev> <49352.patch.06acfb853fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49352#discussion_r230103090
X-GitHub-Login: c0bw3b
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

Missed it before but `autoPatchelfHook` can probably replaced your whole preFixup hook

See https://nixos.wiki/wiki/Packaging/Binaries#autoPatchelfHook and the example linked from there.
