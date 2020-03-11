From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-parser: init at 0.7.4
Date: Wed, 11 Mar 2020 20:38:19 +0000
Message-ID: <82278.rc391254277@nixpkgs.nixlore.dev>
In-Reply-To: <82278.rc390967401@nixpkgs.nixlore.dev>
References: <82278@nixpkgs.nixlore.dev> <82278.rc390967401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82278#discussion_r391254277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pdf-parser/default.nix b/pkgs/tools/misc/pdf-parser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm555 pdf-parser.py $out/bin/pdf-parser.py
> +  '';
> +
> +  preFixup = ''
> +    substituteInPlace $out/bin/pdf-parser.py \
> +      --replace '/usr/bin/python' '${python3Packages.python}/bin/python'

IMHO `buildPythonApplication` shouldn't touch the code itself and it's perfectly fine to manually fix those paths in the sources, so LGTM.
