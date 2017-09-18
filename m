From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent: Make OpenSSL dependency optional
Date: Mon, 18 Sep 2017 16:22:53 +0000
Message-ID: <29522.rc139471157@nixpkgs.nixlore.dev>
In-Reply-To: <29522.rc139414473@nixpkgs.nixlore.dev>
References: <29522@nixpkgs.nixlore.dev> <29522.rc139414473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29522#discussion_r139471157
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -11,13 +16,20 @@ stdenv.mkDerivation rec {
> [...]
> -  propagatedBuildOutputs = [ "out" "openssl" ];
> +  propagatedBuildOutputs = [ "out" ]
> +    ++ stdenv.lib.optional enableOpenssl "openssl"
> +    ;
>  
> -  buildInputs = [ openssl ] ++ stdenv.lib.optional stdenv.isCygwin findutils;
> +  buildInputs = []
> +    ++ stdenv.lib.optional enableOpenssl "openssl"

Oops, you can tell I never actually tried this with `openssl ` enabled...thanks for catching that.
