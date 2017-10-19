From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Thu, 19 Oct 2017 17:05:00 +0000
Message-ID: <30568.rc145762588@nixpkgs.nixlore.dev>
In-Reply-To: <30568.rc145630385@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.rc145630385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r145762588
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preConfigure = "patchShebangs ./scripts/mk_bits_lut";
> +  # doCheck = true;
> +  
> +  propagatedBuildInputs = [ ];
> +
> +  buildInputs = [ ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];

This package does not use autoconf or any other configuration option.  The --prefix option is supplied during the configurePhase, but no corresponding specification is normally provided during the installPhase.  The Makefile for this project assumes the older-style convention of specifying PREFIX when running the install target, which is what the above is intended to accomplish.    This is necessary and works correctly in my testing of this derivation.
