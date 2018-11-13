From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Tue, 13 Nov 2018 00:56:07 +0000
Message-ID: <50231.c438087209@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-438087209
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb tried the above for me but could not reproduce it.

But I fooled myself: That is because for `PyOpenSSL`, there isn't only the above unicode error, but also https://github.com/pyca/pyopenssl/issues/768 on my machine (which I still haven't figured out why).

And I think my issue here in general was that I fooled myself another time:

I was recompiling my system with a glibc that had 1 patch added that I wrote myself (for `malloc_info`, so it should really have no effect on anything). But I added that patch in a `patches = [...]` section [here in the `glibc/default.nix` file](https://github.com/NixOS/nixpkgs/blob/54539972c4a8832765e75440e16d3475c145bef9/pkgs/development/libraries/glibc/default.nix#L35). I did not spot that the above did `callPackage ./common.nix` with my `patches =` as argument in `args`, which overrode the [long list of `patches = [...]` in `common.nix`](https://github.com/NixOS/nixpkgs/blob/54539972c4a8832765e75440e16d3475c145bef9/pkgs/development/libraries/glibc/common.nix#L54) because there is this line below:

https://github.com/NixOS/nixpkgs/blob/54539972c4a8832765e75440e16d3475c145bef9/pkgs/development/libraries/glibc/common.nix#L168

So I accidentally removed all nixpkgs-specific patches from `glibc`, which I finally figured out with an invocation of `nix-diff`:

```
      • The input named `glibc-2.26-131` differs
        - /nix/store/6jccsmli15ydlivh2x4yidxipvx4jf80-glibc-2.26-131.drv:{bin,dev,out}
        + /nix/store/pgh78jldvx8fgwb8bz00l6a14izjmq50-glibc-2.26-131.drv:{bin,dev,out}
        • The set of input sources do not match:
            - /nix/store/59pddys5h0581y68jzl0zf26lqyb5zm2-2.26-75to115.diff.gz
            - /nix/store/5mmhd582d9yav5vhmch237my1gfyb5d2-2.26-115to131.diff.gz
            - /nix/store/5vbd382jzryfwsa30fmaci5z1x6g4sgj-dont-use-system-ld-so-cache.patch
            - /nix/store/7kw224hdyxd7115lrqh9a4dv2x8msq2s-fix-x64-abi.patch
            - /nix/store/khnabr5dkjmz30fklh99ag0ak65nb7wz-2.26-75.patch.gz
            - /nix/store/mnglr8rr7nl444h7p50ysyq8qd0fm1lm-dont-use-system-ld-so-preload.patch
            - /nix/store/r0rc2prwi70hgw4jray5a8sd41fhvjm7-rpcgen-path.patch
            - /nix/store/svkayyzppy2ncmax2m4klgqkya61ln83-nix-locale-archive.patch
            - /nix/store/xkd50xxii6k7l1kmw4l5x6xzbhamcs87-allow-kernel-2.6.32.patch
            - /nix/store/za0pg7fmysrcwrqcal26fnmzw6vycgdn-fix_path_attribute_in_getconf.patch
            + /nix/store/jr56l9wwdfpk0kri2qm1yvcyj3max7m6-malloc_info-Fix-missing-accounting-of-top-chunk.patch
```

Still confirming whether this is the solution with a rebuild, but I'm quite sure that'll be it.
