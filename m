From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Tue, 29 Oct 2019 08:14:05 +0000
Message-ID: <72199.rc339936121@nixpkgs.nixlore.dev>
In-Reply-To: <72199.rc339915372@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.rc339915372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339936121
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -1,49 +1,37 @@
> [...]
> -
> -  configurePhase = ''
> -      sed -i GNUmakefile \
> -        -e 's|-march=native|-fPIC|g' \
> -        -e '/^CXXFLAGS =/s|-g ||'
> -  '';
> -
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];

I'm not sure if there is a better way between adding `libtool` to nativeBuildInputs and patching the makefile.
The former is less verbose.
