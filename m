From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Thu, 15 Jun 2017 15:25:02 +0000
Message-ID: <26554.c308772396@nixpkgs.nixlore.dev>
In-Reply-To: <26554@nixpkgs.nixlore.dev>
References: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554#issuecomment-308772396
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following [test build](https://gist.github.com/pbogdan/60239ec35776f30a32bc8d317872f395) succeeded. Built on top of master @ 90cf4cfabecad2b4e04d1c018f862868bb59b0ca.

The timings for building just the Haskell project once all dependencies are built:

before:

```
real    19m26.297s
user    19m5.064s
sys     1m20.928s
```

after:

```
real    2m16.866s
user    2m50.204s
sys     0m44.228s
```

That's on a project with 13 modules in the library component, 3 executables, a dummy test suite and sizeable dependency footprint.
Test was done in a VM but even on my desktop some of the rsp files involved would take close to 3 minutes to parse which is now down to 2.5s 😄
