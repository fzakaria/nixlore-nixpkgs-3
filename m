From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS on OSX
Date: Wed, 03 Jun 2015 08:38:16 +0000
Message-ID: <8146.c108247574@nixpkgs.nixlore.dev>
In-Reply-To: <8146@nixpkgs.nixlore.dev>
References: <8146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8146#issuecomment-108247574
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_sigh_, it looks like the tune

```
make[5]: Entering directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-atlas-3.10.2.drv-0/ATLAS/build/tune/sysinfo'
```

gets into infinitive loop running this command again and again

```
/opt/local/libexec/apple-gcc42/gcc/i686-apple-darwin13/4.2.1/cc1 -quiet -imultilib x86_64 -D__DYNAMIC__ smuladd.c -fPIC -quiet -dumpbase smuladd.c -mmacosx-version-min=10.7 -mfpmath=sse -msse3 -m64 -mtune=core2 -auxbase smuladd -O2 -fomit-frame-pointer -fPIC -o /private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-atlas-3.10.2.drv-0/cciLIXCS.s
```

only the output file changes.
