From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:56:45 +0000
Message-ID: <84004.rc402024084@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402024084
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/guile-json/${name}.tar.gz";
> +    sha256 = "1wdnx3pf3ygijw49cgl0vqmrlkg96km00h3k20szi24z4q8pqkvk";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig texinfo ];

```suggestion
  nativeBuildInputs = [ pkg-config texinfo ];
```
