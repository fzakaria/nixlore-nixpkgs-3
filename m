From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] cc-wrapper, cc-wrapper-old: Simplify shell logic
Date: Tue, 19 Sep 2017 05:47:26 +0000
Message-ID: <29550.rc139601623@nixpkgs.nixlore.dev>
In-Reply-To: <29550@nixpkgs.nixlore.dev>
References: <29550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29550#discussion_r139601623
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gcc-wrapper-old/default.nix b/pkgs/build-support/gcc-wrapper-old/default.nix
> @@ -56,15 +56,9 @@ stdenv.mkDerivation {
>    langAda = if nativeTools then false else gcc ? langAda && gcc.langAda;
>    langVhdl = if nativeTools then false else gcc ? langVhdl && gcc.langVhdl;
>    zlib = if gcc != null && gcc ? langVhdl then zlib else null;
> -  shell = if shell == "" then stdenv.shell else
> -    if builtins.isAttrs shell then (shell + shell.shellPath)
> -    else shell;
> +  shell = shell + lib.optionalString (stdenv ? shellPath) stdenv.shellPath;

Maybe ```shell = shell + (stdenv.shellPath or "");```?
