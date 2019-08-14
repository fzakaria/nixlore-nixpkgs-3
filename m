From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] nginx: apply patches from 1.16.1 for HTTP/2 vulnerabilities
Date: Wed, 14 Aug 2019 16:14:52 +0000
Message-ID: <66605.rc313962194@nixpkgs.nixlore.dev>
In-Reply-To: <66605.patch.d16d73840610@nixpkgs.nixlore.dev>
References: <66605@nixpkgs.nixlore.dev> <66605.patch.d16d73840610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66605#discussion_r313962194
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -64,7 +64,23 @@ stdenv.mkDerivation {
>  
>    preConfigure = (concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules);
>  
> -  patches = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +  patches = [
> +    # HTTP/2: reject zero length headers with PROTOCOL_ERROR (from 1.16.1)
> +      (fetchpatch {

Thanks a lot, minor nitpick though: Indentation should be 2 spaces, but I merged anyway so we have this in the channel ASAP.
