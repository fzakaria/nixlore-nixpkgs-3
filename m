From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Thu, 28 Jun 2018 19:32:41 +0000
Message-ID: <42574.rc198959849@nixpkgs.nixlore.dev>
In-Reply-To: <42574.rc198616486@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.rc198616486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r198959849
X-GitHub-Login: oyren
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

" stdenv.lib.licenses.unfree, "unfree"
Unfree package that cannot be redistributed. You can build it yourself, but you cannot redistribute the output of the derivation. **Thus it cannot be included in the Nixpkgs channel**. "

So I can close the pull request?
