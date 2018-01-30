From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Tue, 30 Jan 2018 23:09:20 +0000
Message-ID: <34312.rc164907977@nixpkgs.nixlore.dev>
In-Reply-To: <34312.rc164592461@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.rc164592461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164907977
X-GitHub-Login: lopsided98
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

The `HOST` variable is parsed using custom code in the configure script (see [here](/pciutils/pciutils/blob/master/lib/configure#L18)), so it does not follow a standard format (such as the LLVM target triple). When it is not manually specified, it is pieced together from `uname -s`, `uname -r` and a number of other commands depending on the OS. It just so happens that it matches the value of `stdenv.hostPlatform.config` for most systems. The only exception I can see is that when `stdenv.hostPlatform.config == "i686-linux"`, the value of `HOST` should be `i386-linux` (see [line 28](/pciutils/pciutils/blob/master/lib/configure#L28)), so this may break i686 builds, but I don't have a way to test this.
