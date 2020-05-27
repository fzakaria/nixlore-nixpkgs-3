From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 17:06:08 +0000
Message-ID: <89034.rc431304143@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431304143
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      deps/openssl-OpenSSL_1_1_1/
> +    ln -s ${opensslStatic.out.dev}/include deps/openssl-OpenSSL_1_1_1/include 
> +
> +    mkdir -p deps/zlib-1.2.11/
> +    cp ${zlibStatic.out}/lib/libz.a deps/zlib-1.2.11/
> +  '';
> +
> +  propagatedBuildInputs = [ tls-parser pytest ];

couldn't find anything in their setup.py about dependencies, but this should probably be:
```suggestion
  propagatedBuildInputs = [ tls-parser ];
  
  checkInputs = [ pytest ];
```
