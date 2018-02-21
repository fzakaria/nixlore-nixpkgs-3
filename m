From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Wed, 21 Feb 2018 08:16:15 +0000
Message-ID: <35213.c367246057@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-367246057
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the derivation quite heavily. Someone should check that it still makes sense. Anyway, the build is almost successful now. At the very end, at post-installation fixup phase, I get the following error:

```
/nix/store/4gc1xjghbqfwc498cidj53dk5ynwr0zz-suitesparse-5.1.2/share/doc/suitesparse-5.1.2/cholmod/getproto: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/4gc1xjghbqfwc498cidj53dk5ynwr0zz-suitesparse-5.1.2/share/doc/suitesparse-5.1.2/cholmod/getmproto: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-suitesparse-5.1.2.drv-0 in /nix/store/4gc1xjghbqfwc498cidj53dk5ynwr0zz-suitesparse-5.1.2...
RPATH of binary /nix/store/4gc1xjghbqfwc498cidj53dk5ynwr0zz-suitesparse-5.1.2/lib/libspqr.so.2.0.8 contains a forbidden reference to /tmp/nix-build-suitesparse-5.1.2.drv-0
builder for ‘/nix/store/1wzlj7r2ppmqg6biibjsny9ijj6jdcwg-suitesparse-5.1.2.drv’ failed with exit code 1
```

Not yet sure how to fix it.
