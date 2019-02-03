From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Sun, 03 Feb 2019 06:38:18 +0000
Message-ID: <50257.rc253289337@nixpkgs.nixlore.dev>
In-Reply-To: <50257.rc232894217@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev> <50257.rc232894217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#discussion_r253289337
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "mirko";
> +    repo   = "SonOTA";
> +    rev    = "d7f4b353858aae7ac403f95475a35560fb7ffeae";
> +    sha256 = "0jd9xrhcyk8d2plbjnrlpn87536zr6n708797n0k5blf109q3c1z";
> +  };
> +
> +  patches = [ ./set_resource_path.patch ];

Darn, forgot that placeholder doesn't work for `substituteAll` https://github.com/NixOS/nix/issues/1846

So instead you'll have to do
```
postPatch = ''
  substituteInPlace sonota.py --subst-var out
'';
```

with the plain patch.
