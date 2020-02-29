From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Sat, 29 Feb 2020 18:08:53 +0000
Message-ID: <81029.rc386045081@nixpkgs.nixlore.dev>
In-Reply-To: <81029.patch.8cf1cdd2485d@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev> <81029.patch.8cf1cdd2485d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#discussion_r386045081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
> @@ -6,10 +6,13 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ sentencepiece ];
> +  buildInputs = [ sentencepiece.dev ];
>  
>    sourceRoot = "source/python";
> +
> +  # sentencepiece installs 'bin' output.
> +  meta = builtins.removeAttrs sentencepiece.meta [ "outputsToInstall" ];

I think this could be reverted with your newest changes, its not in the other expression anymore
```suggestion
  meta = builtins.removeAttrs sentencepiece.meta [ "outputsToInstall" ];
```
