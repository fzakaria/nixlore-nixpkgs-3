From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.blas-ffi: wrong dependency of blas package
Date: Sun, 20 Oct 2019 08:08:36 +0000
Message-ID: <71182.c544230579@nixpkgs.nixlore.dev>
In-Reply-To: <71182@nixpkgs.nixlore.dev>
References: <71182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71182#issuecomment-544230579
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrVanDalo On my machine, this appears to be working on `master`?  Maybe someone fixed this in the last couple days? 

```console
$ cd /some/path/to/nixpkgs/
$ git checkout master
$ git pull
$ nix-build -A haskellPackages.blas-ffi --arg config '{allowBroken=true;}'
...
/nix/store/nfl0q1xpqpf1rmnaih2c8zpd3invgil2-blas-ffi-0.1
```

`master` is 1f02f7cf6090d.

Could you send a PR setting `blas-ffi` to non-broken?  Here is a video describing how to do this:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968
