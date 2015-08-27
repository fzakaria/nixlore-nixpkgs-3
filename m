From: "arnehormann" <arnehormann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.5 on OSX fails to build unable to locate sysctl
Date: Thu, 27 Aug 2015 17:01:21 +0000
Message-ID: <9437.c135493345@nixpkgs.nixlore.dev>
In-Reply-To: <9437@nixpkgs.nixlore.dev>
References: <9437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9437#issuecomment-135493345
X-GitHub-Login: arnehormann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To maybe save whoever fixes this some time:

It worked for me after changing the install phase in `~/.nix-defexpr/channels/nixpkgs/pkgs/development/compilers/go/1.5.nix`.

I first added `/usr/sbin` to the path and ran into another bug.

That's why I also changed `all.bash` to `make.bash`. That's in no way a proper fix, but I didn't see another way; the bug is apparently related to CGO and [Go issue 11994](https://github.com/golang/go/issues/11994).
I just didn't see where I can best add the official workaround (`-ldflags=-s`) during the tests - probably somewhere in https://github.com/golang/go/blob/master/src/cmd/dist/test.go#L589.

Here's the relevant part of the file after changes:

```
    export PATH="$GOBIN:$PATH:/usr/sbin"
    cd ./src
    echo Building
    ./make.bash
```

I guess it's not the proper way, but I restored the original version of `1.5.nix` afterwards.
Using `nix-build -A` on a fresh clone of nixpks just unleashed a bunch of compilation issues starting with stuff in zlib I didn't want to deal with, so I fumbled through this the way I did.
