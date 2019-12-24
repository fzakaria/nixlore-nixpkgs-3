From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.1.10 -> 1.1.13
Date: Tue, 24 Dec 2019 15:54:04 +0000
Message-ID: <76317.rc361191453@nixpkgs.nixlore.dev>
In-Reply-To: <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
References: <76317@nixpkgs.nixlore.dev> <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76317#discussion_r361191453
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -1,40 +1,28 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig php ];
>    buildInputs = [ jack2Full libsndfile libGLU libGL lv2 cairo ladspaH makeWrapper ];
>  
>    makeFlags = [
> -    "BIN_PATH=$(out)/bin"
> -    "LIB_PATH=$(out)/lib"
> -    "DOC_PATH=$(out)/share/doc"
> +    "PREFIX=$(out)"

Placeholder is preferred to relying on GNUMake interpolation:

```suggestion
    "PREFIX=${placeholder ''out''}"
```
