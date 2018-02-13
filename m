From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] getdns: init -> 1.3.0
Date: Tue, 13 Feb 2018 08:46:02 +0000
Message-ID: <34910.rc167792956@nixpkgs.nixlore.dev>
In-Reply-To: <34910.rc167750097@nixpkgs.nixlore.dev>
References: <34910@nixpkgs.nixlore.dev> <34910.rc167750097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34910#discussion_r167792956
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchurl {
> +    url = "https://getdnsapi.net/releases/${pname}-1-3-0/${pname}-${version}.tar.gz";
> +    sha256 = "920fa2e07c72fd0e5854db1820fa777108009fc5cb702f9aa5155ef58b12adb1";
> +  };
> +
> +  nativeBuildInputs = [ libtool m4 libbsd ];
> +
> +  buildInputs = [ unbound libidn openssl doxygen autoreconfHook

I believe `doxygen` is a build-time only dependency as well.
