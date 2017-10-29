From: "Mankarse" <Mankarse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: clang support
Date: Sun, 29 Oct 2017 11:43:02 +0000
Message-ID: <30918.rc147578442@nixpkgs.nixlore.dev>
In-Reply-To: <30918.rc147571795@nixpkgs.nixlore.dev>
References: <30918@nixpkgs.nixlore.dev> <30918.rc147571795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30918#discussion_r147578442
X-GitHub-Login: Mankarse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1lygz07va6hsv2vlx9zwz5d2n81rxsdhmh0pqxgj8n1bvb1rp0qw";
>    };
>  
> +  makeFlags = concatStringsSep " " (
> +    optional (compiler != null) "compiler=${compiler}" ++

It works fine on darwin because the macos makefile sets the compiler to clang by default:
https://github.com/01org/tbb/blob/2018_U1/build/macos.inc#L60
whereas on linux the compilier is set to gcc by default:
https://github.com/01org/tbb/blob/2018_U1/build/linux.inc#L71
