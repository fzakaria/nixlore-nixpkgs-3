From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Mon, 29 Jan 2018 23:01:20 +0000
Message-ID: <34312.rc164592461@nixpkgs.nixlore.dev>
In-Reply-To: <34312.patch.259b9ff6b009@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.patch.259b9ff6b009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164592461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ zlib kmod which ];
>  
> -  makeFlags = "SHARED=yes PREFIX=\${out}";
> +  makeFlags = [ "SHARED=yes" "PREFIX=\${out}" "STRIP=" "HOST=${stdenv.hostPlatform.system}" "CROSS_COMPILE=${stdenv.cc.targetPrefix}" ];

Uh I don't think this alone is enough? @dtzWill and I ran into problems before with `make` running `./lib/Configure` without any arguments.
