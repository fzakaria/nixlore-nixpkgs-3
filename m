From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools, darwin-bintuils: Don't always bring in headers
Date: Fri, 17 Nov 2017 14:06:02 +0000
Message-ID: <31754.c345252378@nixpkgs.nixlore.dev>
In-Reply-To: <31754@nixpkgs.nixlore.dev>
References: <31754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31754#issuecomment-345252378
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Perl failure seems like a non-deterministic build parallelism issue? I nuked refs and diffed the logs, and didn't see anything interesting, just permutation of build steps. For some reason the succeeding build did 
```
DYLD_LIBRARY_PATH=/private/var/folders/d4/0bw6hrcd1s5962bw7k_k7mjc0000gn/T/nix-build-perl-5.24.3.drv-0/perl-5.24.3 ./miniperl -Ilib make_ext.pl cpan/Getopt-Long/pm_to_blib  MAKE="make" LIBPERL_A=libperl.dylib
```
but the failing one did not before that was needed.
