From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 16 Apr 2020 18:10:07 +0000
Message-ID: <84004.rc409753092@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.ef122b653043@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.ef122b653043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r409753092
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +let
> +  name = "${pname}-${version}";
> +  pname = "guile-gcrypt";
> +  version = "0.2.1";
> +in stdenv.mkDerivation {
> +  inherit name;

```suggestion
stdenv.mkDerivation {
  pname = "guile-gcrypt";
  version = "0.2.1";
```

Seems strange, since you don't do this anywhere else, and I don't see `name` being used. Also, `mkDerivation` does the `name` stuff for you, if you provide `pname` and `version`...
