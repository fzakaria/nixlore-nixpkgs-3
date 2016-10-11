From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pakcs: fixed for darwin
Date: Tue, 11 Oct 2016 04:53:38 +0000
Message-ID: <19437.rc82724361@nixpkgs.nixlore.dev>
In-Reply-To: <19437.rc82686833@nixpkgs.nixlore.dev>
References: <19437@nixpkgs.nixlore.dev> <19437.rc82686833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19437#discussion_r82724361
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -15,20 +15,30 @@ stdenv.mkDerivation {
> [...]
>    buildFlags = "world";
>  
> +  # still not fixed in upstream: abort trap 6 when called through
> +  # symlink on macos, so wrap binary
> +  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> +    local prog="$out/bin/swipl"
> +    local hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
> +    mv $prog $hidden

@copumpkin @LnL7 
wrapProgram additionally adds `-a "$0"` to exec and that breaks PAKCS build: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L113
There is also no need to do so for SWI-Prolog, since there is no additional environment to wrap.
I've added a comment about it to code.

I can do makeWrapper and then sed on wrapper file instead, but not sure whether it will be a better approach.
