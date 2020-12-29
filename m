From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some Guile packages
Date: Tue, 29 Dec 2020 04:22:13 +0000
Message-ID: <79650.rc549562810@nixpkgs.nixlore.dev>
In-Reply-To: <79650.patch.6ba2a549024d@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev> <79650.patch.6ba2a549024d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650#discussion_r549562810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.2.1";
> +
> +  src = fetchurl {
> +    url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig texinfo ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
```
