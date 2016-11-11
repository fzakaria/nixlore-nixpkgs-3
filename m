From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_basho_R16B03: adding to main repository
Date: Fri, 11 Nov 2016 15:19:53 +0000
Message-ID: <20131.rc87604061@nixpkgs.nixlore.dev>
In-Reply-To: <20131.patch.99f33be1fc1a@nixpkgs.nixlore.dev>
References: <20131@nixpkgs.nixlore.dev> <20131.patch.99f33be1fc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20131#discussion_r87604061
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R16B03-1-basho.nix b/pkgs/development/interpreters/erlang/R16B03-1-basho.nix
> @@ -0,0 +1,85 @@
> [...]
> +  patchPhase = '' sed -i "s@/bin/rm@rm@" lib/odbc/configure.in erts/configure.in '';
> +
> +  preConfigure = ''
> +    export HOME=$PWD/../
> +    sed -e s@/bin/pwd@pwd@g -i otp_build
> +  '';
> +
> +  configureFlags= "--with-ssl=${openssl.dev} --enable-smp-support --enable-threads --enable-kernel-poll --disable-hipe ${optionalString odbcSupport "--with-odbc=${unixODBC}"} ${optionalString stdenv.isDarwin "--enable-darwin-64bit"} ${optionalString stdenv.isLinux "--enable-m64-build"}";

Can you rewrite this to use an array of strings instead of a single string?
