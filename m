From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 15:47:57 +0000
Message-ID: <29661.c497378436@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497378436
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further more, on IRC, @symphorien has advised me to look at what flags are added by the compiler wrappers.
So with 
```
$ nix-shell -p clang 
$ export NIX_DEBUG=1
```
this flag is indeed added properly: 
```
  -idirafter
  /nix/store/f3l058q0zvnzr7nvl0jj789pyvljqadw-glibc-2.27-dev/include
```

But if I launch `$ ./result/bin/clang`, there are no flags (absolutely none) that are added.

 @symphorien also advised me to check about the compiler wrappers, which are responsible for automatically adding flags to compiler calls in nixos.

But I have not managed to understand how/where to use wrapCC so as to wrap this custom `clang` compiler that has been built by the `cling` build.

That is really likely to be related to the issue. So I would like to  cc-wrap this custom `clang` used by `cling`.

I found one example which I think uses this mechanism, but I have not figured it out how to reuse this in my case: https://discourse.nixos.org/t/approaches-for-building-packages-with-proprietary-compilers-and-libraries-with-nix/768/10

I'm gonna to read more about cc-wrapper.
But if you have an example nix file doing this, it would be welcome. I'm gonna try checking in nixpkgs if I can get something.
