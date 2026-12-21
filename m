From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: pass LDFLAGS_EX_BE for cross builds
Date: Mon, 21 Dec 2026 13:48:30 +0000
Message-ID: <605270.c7914144255@nixpkgs.nixlore.dev>
In-Reply-To: <605270@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270#issuecomment-7914144255
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I've been running a very minimal build, so didn't hit the `sqlite` issue.

```bash
nix-build -E '
  with import ./. {};
  pkgsCross.aarch64-multiplatform-musl.postgresql.override {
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
  }
'
```

And actually, it fails sooner than loading extensions:

```bash
./result/bin/initdb -D "$(mktemp -d)"
```

```text
FATAL:  could not load library ".../result/lib/dict_snowball.so": Error relocating .../result/lib/dict_snowball.so: palloc0: symbol not found
```
