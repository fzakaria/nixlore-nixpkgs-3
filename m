From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 18:14:28 +0000
Message-ID: <7869.c102831083@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102831083
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The image build failed after a while with this error: 

```
zx0hnalq0sqg98wc1w2g4wjc553sy2ba-pcre-8.37/share/man/man3/pcrestack.3.gz
zx0hnalq0sqg98wc1w2g4wjc553sy2ba-pcre-8.37/share/man/man3/pcresyntax.3.gz
zx0hnalq0sqg98wc1w2g4wjc553sy2ba-pcre-8.37/share/man/man3/pcreunicode.3.gz

sent 910,072,979 bytes  received 672,996 bytes  3,145,927.37 bytes/sec
total size is 907,457,071  speedup is 1.00
error: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
[  296.396110] reboot: Power down
builder for ‘/nix/store/6j9gk0c0gbhaxfdsppbb89x4s59gnh9s-nova-image.drv’ failed with exit code 1
error: build of ‘/nix/store/6j9gk0c0gbhaxfdsppbb89x4s59gnh9s-nova-image.drv’ failed
```

I'm looking at the other (working) image builders to see whether there is something I can use to fix the error.
