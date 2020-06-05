From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Fri, 05 Jun 2020 07:20:19 +0000
Message-ID: <89034.rc435734351@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc435563552@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc435563552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r435734351
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      };
> +      configureFlags = oldAttrs.configureFlags ++ nasslOpensslFlagsCommon;
> +      patches = [ ];
> +      buildInputs = oldAttrs.buildInputs ++ [ zlibStatic ];
> +      # openssl_1_0_2 needs `withDocs = false`
> +      outputs = lib.remove "doc" oldAttrs.outputs;
> +    }
> +  );

Could you try opening an issue upstream about linking against system openssl?
