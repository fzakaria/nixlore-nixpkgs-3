From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Sat, 15 Sep 2018 07:39:58 +0000
Message-ID: <46669.rc217878690@nixpkgs.nixlore.dev>
In-Reply-To: <46669.patch.56b95ba43760@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev> <46669.patch.56b95ba43760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#discussion_r217878690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -10,7 +10,13 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./memory-leak.patch ./no-install-statedir.patch ];
> +  patches = [
> +    ./memory-leak.patch
> +    ./no-install-statedir.patch
> +
> +    # prevent tests from failing on old kernels
> +    ./disable-getdtablesize-test.patch

It might be a good idea to report this also upstream.
