From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: clang support
Date: Sun, 29 Oct 2017 11:38:46 +0000
Message-ID: <30918.rc147578363@nixpkgs.nixlore.dev>
In-Reply-To: <30918.rc147571795@nixpkgs.nixlore.dev>
References: <30918@nixpkgs.nixlore.dev> <30918.rc147571795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30918#discussion_r147578363
X-GitHub-Login: LnL7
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

was just wondering if we could get rid of the conditional, it seems to work fine on darwin at the moment tho (that uses clang by default)
