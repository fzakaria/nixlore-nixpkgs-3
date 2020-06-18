From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Thu, 18 Jun 2020 21:09:16 +0000
Message-ID: <89034.rc442503896@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc435563552@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc435563552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r442503896
X-GitHub-Login: veehaitch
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

I've tried that and, unfortunately, tests started to fail.

NB: I've just updated `tls-parser` and `sslyze` to the latest upstream version.
