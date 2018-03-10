From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sat, 10 Mar 2018 20:35:59 +0000
Message-ID: <36428.rc173634024@nixpkgs.nixlore.dev>
In-Reply-To: <36428.patch.388a0eeec9b0@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev> <36428.patch.388a0eeec9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#discussion_r173634024
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      make install PREFIX=$out LIBDIR=$out/share/satysfi
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      homepage = https://github.com/gfngfn/SATySFi;
> +      description = "A statically-typed, functional typesetting system";
> +      license = licenses.lgpl3;
> +      maintainers = [ maintainers.mt-caret ];

Please add a `platforms` attribute.
