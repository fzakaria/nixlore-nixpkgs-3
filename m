From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many i686 packages are not build with large file support
Date: Sun, 25 Oct 2026 01:25:52 +0000
Message-ID: <24016.c6391929379@nixpkgs.nixlore.dev>
In-Reply-To: <24016@nixpkgs.nixlore.dev>
References: <24016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24016#issuecomment-6391929379
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following overlay fixes build/check for ~80% of packages which would previously fail:

```
self: super:
self.lib.optionalAttrs super.stdenv.hostPlatform.is32bit
{
  stdenv = super.overrideMkDerivationArgs
    (args: {
      env = (args.env or { }) // {
        NIX_CFLAGS_COMPILE_BEFORE = (args.env.NIX_CFLAGS_COMPILE_BEFORE or "")
          # + " -D_LARGEFILE_SOURCE"  # some distros enable this? haven't seen it fix anything yet.
          + " -D_FILE_OFFSET_BITS=64"
          ;
      };
    })
    super.stdenv;
}
```

probably wants to be scoped to `isGnu` also. IIUC musl's file APIs unconditionally use 64 bit sizes. so an alternative fix may be to alias `pkgsi686Linux` to be a musl-based package set similar to how `pkgsStatic` is musl.

note that i haven't confirmed whether this overlay fixes any _runtime_ behavior though.
