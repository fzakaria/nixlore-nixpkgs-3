From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Wed, 01 Mar 2017 15:06:58 +0000
Message-ID: <23227.c283365284@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#issuecomment-283365284
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though I can't offer much help I'm a light -1 on introducing more binary installs, even if that's a bit more effort. Source installs allow us to track the real build dependencies, and to apply patches or overrides later. It's also useful for reproducible builds.

For some packages we don't have a functioning build tool yet, e.g. bazel & tensorflow, or some maven packages. In this specific instance though I think all that's needed is a bit of fiddling.

E.g. I run a go project with a custom Makefile and my installer looks like this:

```
  buildPhase = ''
    shopt -s extglob
    mkdir -p ./src/github.com/coreos/dex
    mv !(src) ./src/github.com/coreos/dex
    GOPATH=$PWD
    cd ./src/github.com/coreos/dex
    make
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp bin/dex $out/bin
  '';
```
