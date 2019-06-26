From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 18:16:18 +0000
Message-ID: <63821.rc297802736@nixpkgs.nixlore.dev>
In-Reply-To: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297802736
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig wafHook gnum4
> +    asciidoc docbook_xsl libxslt
> +    python pythonPackages.wrapPython
> +  ];
> +
> +  buildInputs = [ libbsd libcap bison openssl_1_1 python ]
> +    ++ lib.optional withSeccomp libseccomp
> +    ++ lib.optional stdenv.isLinux pps-tools;

```suggestion
    ++ lib.optionals stdenv.isLinux [ libcap pps-tools ];
```
