From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 16:44:54 +0000
Message-ID: <607101.rc5056118049@nixpkgs.nixlore.dev>
In-Reply-To: <607101.rc5054077658@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.rc5054077658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5056118049
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225164454.w_ukmkOc4JZhm7eGKyodnbvRXLvseAmkJmQqdUEYgsk@z>

> diff --git a/nixos/tests/systemd-initrd-luks-pkcs11.nix b/nixos/tests/systemd-initrd-luks-pkcs11.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  # Allow the test node to set nixpkgs.overlays for the vmTools workaround.
> +  node.pkgsReadOnly = false;
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      # Temporary workaround: vmTools.initrdUtils omits libz.so.1. The disk

@flokli : We need it because we set `virtualisation.useBootLoader = true`, When activated, it uses `pkgs.vmTools.runInLinuxVM`. This, in turns uses `kmod` to load kernel modules. The used `kmod` runs in the <https://github.com/NixOS/nixpkgs/blob/8e55e449236f4c85006938cd643fb740e61fce4f/pkgs/build-support/vm/default.nix#L88-L115> environment. `kmod` currently depends on `zlib`, however `zlib` is not included in the environment `initrd-utils` builds (see the `# Copy what we need from Glibc.` comment).

Here's the error we observed without that workaround:
```log
loading kernel modules...
insmod: error while loading shared libraries: libz.so.1:
cannot open shared object file: No such file or directory
```
Note that this breaks other tests that set `useBootLoader = true` such as `nixosTests.systemd-initrd-luks-password` (same error message).

No, I did not yet open another PR to fix the root issue (out of scope of this PR). For that other PR, I see 2 distinct solutions:

**Sol1**: Add `zlib` to `vmTools.initrdUtils`'s copy set.
**Sol2**: Disable `zlib` support in `vmTools`'s `kmod` (our current local workaround).

However, I think **Sol1** would be preferable.

I did not yet investigate why latest `master` introduced this regression.

Indeed, once a PR that fixes this `zlib` issue is submitted, it would be good to reference it here.
