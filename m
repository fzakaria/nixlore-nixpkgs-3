From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Fri, 17 Apr 2020 19:01:57 +0000
Message-ID: <79175.rc410414698@nixpkgs.nixlore.dev>
In-Reply-To: <79175.rc409874331@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev> <79175.rc409874331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#discussion_r410414698
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  nativeBuildInputs = [ gnustep.make makeWrapper python2 ];
> +  buildInputs = [ gnustep.base sope openssl_1_1 libmemcached (curl.override { openssl = openssl_1_1; }) ]
> +    ++ optional (openldap != null) openldap;
> +
> +  patches = [
> +    # TODO: take a closer look at other patches in https://sources.debian.org/patches/sogo/ and https://github.com/Skrupellos/sogo-patches
> +    (fetchpatch {

Updated, hash didn't change.
