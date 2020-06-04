From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Thu, 04 Jun 2020 21:56:58 +0000
Message-ID: <89034.rc435575311@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc435563552@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc435563552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r435575311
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

Would it be possible to patch the library to link against system openssl instead of building a local static copy? Maybe open an issue upstream.
