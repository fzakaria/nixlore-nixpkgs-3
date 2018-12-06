From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-genphrase: init at 0.1
Date: Thu, 06 Dec 2018 19:30:05 +0000
Message-ID: <51631.rc239583848@nixpkgs.nixlore.dev>
In-Reply-To: <51631.rc239580718@nixpkgs.nixlore.dev>
References: <51631@nixpkgs.nixlore.dev> <51631.rc239580718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51631#discussion_r239583848
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/genphrase.nix b/pkgs/tools/security/pass/extensions/genphrase.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "pass-genphrase";
> +    rev = "${version}";
> +    sha256 = "0vcg3b79n1r949qfn8ns85bq2mfsmbf4jw2dlzif8425n8ppfsgd";
> +  };
> +
> +  patchPhase = ''
> +    sed -i -e "s|/usr/lib|$out/lib|" genphrase.bash
> +    sed -i -e 's|$0|${pass}/bin/pass|' genphrase.bash

These two comments mean you can omit `patchPhase` completely.
