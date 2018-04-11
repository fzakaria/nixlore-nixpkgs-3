From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Wed, 11 Apr 2018 22:35:06 +0000
Message-ID: <38781.rc180918135@nixpkgs.nixlore.dev>
In-Reply-To: <38781.rc180904376@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.rc180904376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r180918135
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "003invnixqy1h4lb358vwrxykxzp15csaddkgq3pqqmswnva5908";
> +  };
> +
> +  hardeningDisable = [
> +    "fortify"

There are explicit checks for that, no specific failure:

```
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -U_FORTIFY_SOURCE -Isrc/cysignals -Ibuild/src -Ibuild/src/cysignals -I/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/include/python2.7 -c build/src/cysignals/signals.c -o build/temp.linux-x86_64-2.7/build/src/cysignals/signals.o
In file included from build/src/cysignals/signals.c:602:0:
build/src/cysignals/implementation.c:27:2: error: #error "cysignals must be compiled without _FORTIFY_SOURCE"
 #error "cysignals must be compiled without _FORTIFY_SOURCE"
  ^~~~~
In file included from build/src/cysignals/signals.c:602:0:
build/src/cysignals/implementation.c:66:1: warning: function declaration isn't a prototype [-Wstrict-prototypes]
 static cysigs_t cysigs;
 ^~~~~~
```
