From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sat, 04 May 2019 23:13:04 +0000
Message-ID: <60952.rc280998130@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r280998130
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    { name = "vegetation"; sha256 = "1y5d97nfmvax7y4fr0y5v0c8zb1ajkqwx76kjd4qc9n4spdsi5sc"; }
> +    { name = "weapons"; sha256 = "103g1dhxv5ffz4ddg2xcbshbgv9606chsbas3pzk6h9ybqsyjrqh"; }
> +    { name = "wicked"; sha256 = "1884rk34a2dj83gz82rc4zh3ch0dyj5221hvsr0a5h60578i7yj6"; }
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "${baseName}-${version}";

```suggestion
  pname = "redeclipse";
```

is enough - you can get rid of `basename`.
