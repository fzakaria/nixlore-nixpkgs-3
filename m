From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: add support for python plugin
Date: Fri, 01 Jun 2018 17:16:06 +0000
Message-ID: <41357.rc192460368@nixpkgs.nixlore.dev>
In-Reply-To: <41357.rc192421886@nixpkgs.nixlore.dev>
References: <41357@nixpkgs.nixlore.dev> <41357.rc192421886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41357#discussion_r192460368
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -41,18 +41,19 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  patches = [ ./mime.patch ];
> +  patches = [ ./mime.patch ./disable-python-detection.patch ];

I can provide you the config.log, if you want to. The relevant part looks something like:
```
| #include <dlfcn.h>
|                    #define PYTHON_SO_FILE "libpython2.7.so"
|
| int
| main ()
| {
| if (!dlopen(PYTHON_SO_FILE, RTLD_NOW | RTLD_GLOBAL)) return 1; return 0;
|   ;
|   return 0;
| }
|
configure:22304: result: no
configure:22306: WARNING: Could not find Python shared libary: libpython2.7.so. Maybe you need to install development packages for Python.```
