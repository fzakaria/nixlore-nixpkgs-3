From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:40:08 +0000
Message-ID: <84004.rc402019911@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.ef122b653043@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.ef122b653043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402019911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  inherit name;
> +
> +  src = fetchurl {
> +    url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook libtool pkgconfig texinfo ];

autoreconf should bring that in
```suggestion
  nativeBuildInputs = [ autoreconfHook pkgconfig texinfo ];
```
