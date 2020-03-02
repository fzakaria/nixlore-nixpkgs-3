From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: split into multiple outputs, optional gperftools
Date: Mon, 02 Mar 2020 17:04:07 +0000
Message-ID: <81029.rc386524467@nixpkgs.nixlore.dev>
In-Reply-To: <81029.rc386045081@nixpkgs.nixlore.dev>
References: <81029@nixpkgs.nixlore.dev> <81029.rc386045081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81029#discussion_r386524467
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

oh, I didn't realize multiple outputs did this... hmm
