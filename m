From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Sun, 01 Mar 2020 15:09:19 +0000
Message-ID: <81029.rc386115528@nixpkgs.nixlore.dev>
In-Reply-To: <81029.rc386045081@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev> <81029.rc386045081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#discussion_r386115528
X-GitHub-Login: danieldk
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

If I remove that and inherit `meta` as-is, `meta.outputsToInstall` has an incorrect value of `[ "bin" ]` again. That's also the case when inheriting from `sentencepiece.dev`:

```
nix-repl> sentencepiece.dev.meta.outputsToInstall  
[ "bin" ]
```
