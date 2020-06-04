From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Thu, 04 Jun 2020 21:29:00 +0000
Message-ID: <89034.rc435563552@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r435563552
X-GitHub-Login: jonringer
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

This all seems to be pretty fragile to me, and I'm not a big fan of continuing usage of openssl1.0 which has has known CVEs open.

opinions? @jtojnar @mweinelt @vcunat
