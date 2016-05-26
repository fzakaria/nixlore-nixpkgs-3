From: "calmh" <calmh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Thu, 26 May 2016 16:44:19 +0000
Message-ID: <15674.c221927382@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221927382
X-GitHub-Login: calmh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The asset thing isn't behind go generate, for raisins. However, the easiest starting point ought to be

```
go run build.go -no-upgrade install
```

which should do the right thing, assuming the build directory is in the correct place in $GOPATH or in a place that could be made to be the right place by guessing a $GOPATH.

If you make that work, we'll guarantee it keeps working, as that is how we build all our stuff.
