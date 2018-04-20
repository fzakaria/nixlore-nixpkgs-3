From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure: 0.66 -> 0.68
Date: Fri, 20 Apr 2018 02:32:02 +0000
Message-ID: <38927.rc182932554@nixpkgs.nixlore.dev>
In-Reply-To: <38927.rc182842304@nixpkgs.nixlore.dev>
References: <38927@nixpkgs.nixlore.dev> <38927.rc182842304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38927#discussion_r182932554
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/pure/default.nix b/pkgs/development/interpreters/pure/default.nix
> @@ -3,14 +3,12 @@
> [...]
> +  version="0.68";
>    name="${baseName}-${version}";
> -  extension="tar.gz";
>  
>    src = fetchurl {
> -    url="https://bitbucket.org/purelang/${project}/downloads/${name}.${extension}";
> -    sha256="42df6832476e8bee3a7ca179671284c1edd7bc82b71062fa0de62fd2117ee676";
> +    url="https://github.com/agraef/pure-lang/releases/download/${name}/${name}.tar.gz";

Yes, I think it's possible, but I'm not sure it is desirable.

The agraef/pure-lang repo is a "mega repo" containing Pure plus a bunch of Pure modules.  The maintainer packages up parts of the repo and uploads them using github's releases functionality.   If we used `fetchFromGitHub`, we would end up downloading a lot more than necessary just to build Pure.

Also, the release tarballs have had some autoconf, bison, etc. stuff run on them, so they have `configure` scripts, etc. ready to go.  I would need to update the build script to run this stuff instead.

If you think it's still worthwhile, let me know and I'll make the changes.
