From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 04 Apr 2020 22:18:11 +0000
Message-ID: <19965.c609096508@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-609096508
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this has been fixed!

Here's the closure of `openssl.bin` -- no Perl, and total size <8MB excluding glibc:
```
$ nix path-info -s $(nix-store -qR $(nix-build -A openssl.bin))
/nix/store/0gr5bsynx3qnxwplqdzgj0gb60mhnzy0-libunistring-0.9.10	    1634416
/nix/store/2lygwhmhagpi7k6pxnw8wimh6aiih5z2-openssl-1.1.1d     	    4146504
/nix/store/5ljnwy2i3gg6irysjyqacj61qs90y9cr-openssl-1.1.1d-bin 	     771744
/nix/store/7s4pysk2smm1xdp787lkfz31l39l5lvf-libidn2-2.3.0      	     222672
/nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30         	   31082264
```
I got here from looking at #83446. @oxalica observes there:
> now the perl script `c_rehash` produced by `openssl.bin` has shebang `#!/usr/bin/env perl`, which means we don't need to substitute it anymore.

and I think that same change in the (upstream?) shebang line would also have fixed this issue.
