From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Sun, 06 Jan 2019 19:39:43 +0000
Message-ID: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In #47411 @grahamc states that layers no longer care about the order that they appear in. This is true for image tarballs, but for images "loaded" into the Docker daemon this depends on what driver you use.

[`overlay2`](https://docs.docker.com/storage/storagedriver/overlayfs-driver/#image-and-container-layers-on-disk) (currently the recommended driver) and ·[`device-mapper`](https://docs.docker.com/storage/storagedriver/device-mapper-driver/#image-and-container-layers-on-disk) (the fallback if `overlay2` is unavailable) both use a "snapshot" stack to implement layers, meaning that the whole stack up to that point must match in order for the cache to hit.

The only driver I could find that does *not* seem to use a snapshot stack is the deprecated [`aufs`](https://docs.docker.com/storage/storagedriver/aufs-driver/#example-image-and-container-on-disk-constructs) (but I haven't been able to verify this, since I don't have any systems with AUFS-enabled kernels).

### Steps to reproduce

1. Create a docker image with some dependencies.
```
with import <nixpkgs> {};
dockerTools.buildLayeredImage {
    name = "test-image";
    config.Cmd = writeScript "test-script"
      ''
        #!${bash}/bin/bash
        echo hi!
        # Let's add some more dependencies
        ${utillinux}/bin/lscpu
      '';
    maxLayers = 120;
}
```
2. Build and load it into the daemon (`docker load -i $(nix-build --no-out-link)`).
3. Make some trivial change to the image (such as changing the message from `hi!` to `hey!`)
4. Rebuild and reload the image

Expected: Two layers are loaded (the "top" derivation layer and the customization layer), while the rest are reused.

Actual: Almost all layers are reloaded, since the shared snapshot stack is very small.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(teo): `"nixpkgs-19.03pre164887.4001dd679f3"`
 - nixpkgs: `/home/teo/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53515
