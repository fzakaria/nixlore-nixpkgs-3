From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Tue, 20 Aug 2019 21:33:29 +0000
Message-ID: <67115.rc315913662@nixpkgs.nixlore.dev>
In-Reply-To: <67115.rc315912245@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.rc315912245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r315913662
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,18 +1,53 @@
> [...]
> +    sha256 = "1g1lg3pba1gqkfj7s4s50qyzl0j7i1wk4fsgwmk6rzmy714bwgg0";
>      name = "${name}.tar.gz";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> -
> -  dontPatchELF = true;
> +  libPath = makeLibraryPath [

I would prefer this to be in a let binding, above the derivation (don't feel strongly about this), but it would avoid `$libPath` being set during the build
