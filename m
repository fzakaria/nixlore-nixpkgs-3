From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 10 Jun 2020 14:04:54 +0000
Message-ID: <89034.rc438148194@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc435563552@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc435563552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r438148194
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

I'm not sure how to proceed here. Support for using the system OpenSSL (and, hence, dynamic linking) would require upstream work but would still require custom compile flags. However, as @vcunat already pointed out, we'd likely use this build of OpenSSL for Nassl only; this raises the question if static linking is actually an issue here. All the same applies for the legacy version.
