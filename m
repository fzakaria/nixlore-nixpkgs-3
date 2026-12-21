From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: pass LDFLAGS_EX_BE for all cross builds
Date: Mon, 21 Dec 2026 19:05:58 +0000
Message-ID: <605270.c7923358676@nixpkgs.nixlore.dev>
In-Reply-To: <605270@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270#issuecomment-7923358676
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221190558.BYVnYCPn9zL58Kq3oyhWJuMh31fLUOYKQyyaVhcJzZE@z>

I can reproduce the failure on `master` with the following command:

```
nix-build -E '
  (with import ./. {};
  pkgsCross.musl64.postgresql.override {
    jitSupport = false;
    pythonSupport = false;
    perlSupport = false;
    tclSupport = false;
    pamSupport = false;
    systemdSupport = false;
    icuSupport = false;
    curlSupport = false;
    gssSupport = false;
    uringSupport = false;
    numaSupport = false;
  }).pkgs.pg_byteamagic.tests
'
```

(any extension would do, ofc - this is just a simple way of running the `initdb` inside a derivation build)

This PR then indeed fixes that.
