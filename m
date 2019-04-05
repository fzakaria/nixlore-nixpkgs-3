From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 19:29:14 +0000
Message-ID: <58994.rc272716500@nixpkgs.nixlore.dev>
In-Reply-To: <58994.rc272446991@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.rc272446991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272716500
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,107 @@
> [...]
> +      wrapProgram $out/sublime_merge \
> +        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
> +        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
> +        "''${gappsWrapperArgs[@]}"
> +    '';
> +  };
> +in stdenv.mkDerivation {
> +  name = "sublime-merge-${buildVersion}";

Yeah, we need documentation on this really soon.

Simply put, the `name` attribute is the derivation name. And when attributes `pname` and `version` are present they get concatenated to `name = "${pname}-${version}"`

> https://github.com/NixOS/nixpkgs/blob/c40f2114992f7387013a6113ebfd99ae63ec4f91/pkgs/stdenv/generic/make-derivation.nix#L181

This exists because you frequently want to reuse the value of `pname` and `version` throughout the expression.
