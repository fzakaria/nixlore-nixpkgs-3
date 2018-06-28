From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Thu, 28 Jun 2018 19:36:01 +0000
Message-ID: <42574.rc198960712@nixpkgs.nixlore.dev>
In-Reply-To: <42574.rc198616486@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.rc198616486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r198960712
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  in ''
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" \
> +      $out/Write/Write
> +  '';
> +
> +  meta = with stdenv.lib; {

You should read "it won't be build by hydra, but compiled locally". There are dozens of unfree derivations in nixpkgs: https://search.nix.gsc.io/?q=unfree&i=nope&files=pkgs&repos=
The formulation is arguably misleading, maybe the docs need to be made clearer.
