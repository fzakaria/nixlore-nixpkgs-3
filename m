From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:46:13 +0000
Message-ID: <89034.rc431461143@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431461143
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "nabla-c0d3";
> +    repo = name;
> +    rev = version;
> +    sha256 = "19fnnbdmpfdpmadqqcnj79hh72wrjiahn58rbxis4586ydyi552g";
> +  };
> +
> +  patchPhase = ''
> +    sed -i 's/cryptography>=2.6,<=2.9/cryptography>=2.6,<=${cryptography.version}/g' setup.py

use nix substitute helper, and semver version bounds
```suggestion
    substituteInPlace setup.py \
      --replace "cryptography>=2.6,<=2.9" "cryptography>=2.6,<=3"
```
