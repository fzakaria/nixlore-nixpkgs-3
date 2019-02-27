From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Wed, 27 Feb 2019 03:26:37 +0000
Message-ID: <55367.rc260580628@nixpkgs.nixlore.dev>
In-Reply-To: <55367.rc257536435@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.rc257536435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r260580628
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    EOF
> +
> +    make oldconfig
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ] ++ stdenv.lib.optional enableStatic "LDFLAGS=--static";
> +
> +  # tests currently (as of 0.8.0) get stuck in an infinite loop

That update indeed makes the tests work.
