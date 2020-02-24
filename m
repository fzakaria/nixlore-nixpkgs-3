From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for non-default bins
Date: Mon, 24 Feb 2020 15:21:49 +0000
Message-ID: <80869.c590376031@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869#issuecomment-590376031
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06:59 24.02.20, Alex Crawford wrote:
> Let me clarify. Cargo _will_ build both binaries with the `--bins`
> flag (each one will have the respective name specified in Cargo.toml).
> The issue is just that if I install the sccache derivation, I won’t be
> able to install the (as of yet nonexistent) sccache-dist derivation
> (due to both providing `sccache`).

This sounds more like you need a multiple output derivation. You would
move binaries in a dedicated output that users then can select. This has
the benefit of doing the whole dependency compilation only once and not
for every other binary that package might provide.

If you then need another version of `sccache-dist` you would override
the source (as usual) and just pick the `.dist` output.

That would be something you do during `installPhase`. You move some
binaries to another output.

```
…
buildRustPackage {
   …
   outputs = [ "out" "dist" ];

   postInstall = ''
     moveToOutput "bin/sccache-dist" "$dist"
   '';
}
```

In `pkgs/top-level/all-packages.nix` you
would then just refer to them like this:

```
sccache = pkgs.callPackage ./somewhere.nix {};
sccache-dist = sccache.dist;
```


In your system configuration you would then just say

```
environment.systemPackages = [ pkgs.sccache.dist ];
```

to only install the `dist` output.
