From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: fix build on darwin
Date: Thu, 21 Feb 2019 16:27:35 +0000
Message-ID: <56116.c466066142@nixpkgs.nixlore.dev>
In-Reply-To: <56116@nixpkgs.nixlore.dev>
References: <56116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56116#issuecomment-466066142
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess so... It doesn't really make sense to use it for bootstrapping on Darwin if it's gcc-only. But we could do something like this:

```
libgcc = callPackage ../development/libraries/gcc/libgcc {
  stdenv = if stdenv.cc.isGNU then stdenvNoLibs else gccStdenv;
};
```
