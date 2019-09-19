From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 13:02:29 +0000
Message-ID: <69088.rc326160928@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326128224@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326128224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326160928
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    homepage = https://webmacs.readthedocs.io/en/latest/;
> +    changelog = https://github.com/parkouss/webmacs/blob/master/CHANGELOG.md;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jacg ];
> +    platforms = platforms.all;
> +  };
> +
> +  preBuild = "CC=g++";

Yup:
````
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/build/source/vendor/bloom-filter-cpp -I/build/source/vendor/hashset-cpp -I/build/source/vendor/ad-block -I/nix/store/96p42644i76jqgdkxjgyl3f0c8n8k16j-python3-3.7.4/include/python3.7m -c /build/source/c/adblock.c -o build/temp.linux-x86_64-3.7/build/source/c/adblock.o -g0 -std=c++11
cc1: warning: command line option ‘-std=c++11’ is valid for C++/ObjC++ but not for C
/build/source/c/adblock.c:19:10: fatal error: iostream: No such file or directory
 #include <iostream>
          ^~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1
builder for '/nix/store/lb8cqs8ypcsb94mj85r7k1kv1s73r51b-webmacs-0.8.drv' failed with exit code 1
````

... which is to be expected, when compiling C++ programs with a C compiler (unless you explicitly tell it where to find the C++ standard libraries ... but that's kinda the point of g++: it takes care of those sorts of things).
