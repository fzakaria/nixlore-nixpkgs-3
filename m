From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flex: fix for cross
Date: Tue, 23 Jan 2018 00:34:35 +0000
Message-ID: <34170.rc163113731@nixpkgs.nixlore.dev>
In-Reply-To: <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
References: <34170@nixpkgs.nixlore.dev> <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34170#discussion_r163113731
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -19,27 +19,30 @@ stdenv.mkDerivation rec {
> [...]
> -  propagatedBuildInputs = [ m4 ];
> +  nativePropagatedBuildInputs = [ m4 ];
>  
>    postConfigure = stdenv.lib.optionalString (stdenv.isDarwin || stdenv.isCygwin) ''
>      sed -i Makefile -e 's/-no-undefined//;'
>    '';
>  
>    crossAttrs = {

I wan't to get rid of `crossAttrs`, so could you make all the inner attributes conditional "top-level" ones instead?
