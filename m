From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 09 Apr 2018 16:37:17 +0000
Message-ID: <35194.rc180156198@nixpkgs.nixlore.dev>
In-Reply-To: <35194.patch.e11848528716@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev> <35194.patch.e11848528716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#discussion_r180156198
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -1,40 +1,73 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> -  name = "rabbitmq-server-${version}";
> +let
> +  # we only need that one glibc binary (28k instead of 2.7M)
> +  getconf = runCommand "getconf" {} ''
> +    install -D ${stdenv.lib.getBin stdenv.cc.libc}/bin/getconf $out/bin/getconf
> +  '';

This is the change that might have broken MacOS.
