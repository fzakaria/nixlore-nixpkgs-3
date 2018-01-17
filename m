From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mencal: init at 3.0
Date: Wed, 17 Jan 2018 00:27:34 +0000
Message-ID: <33958.rc161927249@nixpkgs.nixlore.dev>
In-Reply-To: <33958.patch.7e8862632235@nixpkgs.nixlore.dev>
References: <33958@nixpkgs.nixlore.dev> <33958.patch.7e8862632235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33958#discussion_r161927249
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mencal/default.nix b/pkgs/applications/misc/mencal/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://kyberdigi.cz/projects/mencal/files/${name}.tar.gz";
> +    sha256 = "9328d0b2f3f57847e8753c5184531f4832be7123d1b6623afdff892074c03080";
> +  };
> +
> +  preBuild = ''
> +      substituteInPlace mencal --replace "/usr/bin/perl" "${perl}/bin/perl"

Shebang will be automatically patched if you put `perl` into `buildInputs`.
