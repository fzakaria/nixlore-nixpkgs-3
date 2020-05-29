From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Fri, 29 May 2020 07:22:48 +0000
Message-ID: <89034.rc432301020@nixpkgs.nixlore.dev>
In-Reply-To: <89034.rc432146115@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.rc432146115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r432301020
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +        url = "https://www.openssl.org/source/${name}.tar.gz";
> +        sha256 = "1zqb1rff1wikc62a7vj5qxd1k191m8qif5d05mwdxz2wnzywlg72";
> +      };
> +      configureFlags = oldAttrs.configureFlags ++ nasslOpensslFlagsCommon;
> +      patches = [ ];
> +      buildInputs = oldAttrs.buildInputs ++ [ zlibStatic ];
> +    }
> +  );

Excellent idea! This works now without the `openssl-1.0.2e` warning / limitation 👍
