From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 04:51:33 +0000
Message-ID: <75106.rc355100228@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355039560@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355039560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355100228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  pname = "sentencepiece";
> +  inherit (sentencepiece) version src meta;
> +
> +  postPatch = ''
> +    cd python
> +  '';
> +  buildInputs = [ sentencepiece ];
> +  nativeBuildInputs = [ pkgconfig ];

actually, that makes sense, when it evaluates the derivation, that's when it will set the sourceRoot value, which doesn't exist, so if you do the bash substitution like i recommended it would just be empty so `sourceRoot="$sourceRoot/python"` would be just "/python", which isn't right. Sorry for leading you astray :(
