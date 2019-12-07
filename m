From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 03:08:28 +0000
Message-ID: <75106.rc355095708@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355039560@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355039560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355095708
X-GitHub-Login: pashashocky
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

this works though: 

```
  nativeBuildInputs = [ pkgconfig ];
  buildInputs = [ sentencepiece ];

  postUnpack = "sourceRoot=$sourceRoot/python";

```
