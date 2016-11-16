From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fetchpypi: fetch tarballs from pypi
Date: Wed, 16 Nov 2016 22:33:30 +0000
Message-ID: <20481.rc88347313@nixpkgs.nixlore.dev>
In-Reply-To: <20481.patch.2a148c0d75b1@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev> <20481.patch.2a148c0d75b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481#discussion_r88347313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/support/fetchpypi/default.nix b/pkgs/development/python-modules/support/fetchpypi/default.nix
> @@ -0,0 +1,6 @@
> +{ fetchurl, filename }:
> +
> +let
> +  data = builtins.fromJSON (builtins.readFile filename);
> +in pname: fetchurl {url=data.${pname}.url; sha256=data.${pname}.sha256; meta.version=data.${pname}.version;}

How about?

```
in pname: with data.${pname}; fetchurl { inherit url sha256; meta.version = version;}

```

I'm not sure, but it could probably make a difference in performance, when the hash lookup only have to be done once.
