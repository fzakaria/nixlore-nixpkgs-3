From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: Do not use patchelf.
Date: Fri, 07 Oct 2016 08:55:55 +0000
Message-ID: <19314.rc82351732@nixpkgs.nixlore.dev>
In-Reply-To: <19314.patch.81c35bb2f949@nixpkgs.nixlore.dev>
References: <19314@nixpkgs.nixlore.dev> <19314.patch.81c35bb2f949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19314#discussion_r82351732
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nimble/default.nix b/pkgs/development/tools/nimble/default.nix
> @@ -12,22 +12,22 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  buildInputs = [ nim ];
> +  buildInputs = [ nim openssl ];
> 
>    patchPhase = ''
>      substituteInPlace src/nimble.nim.cfg --replace "./vendor/nim" "${nim}/share"
> +    cat >>src/nimble.nim.cfg <<END
> +--clib:crypto

I don't like the indentation of this. Wouldn't `echo "--clib:crypto" > src/nimble.nim.cfg` be enough here?
