From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bootstrap: enable https for bootstrap curl using wolfssl
Date: Thu, 26 Nov 2015 17:01:28 +0000
Message-ID: <11287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11287
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was spurred by https://github.com/NixOS/hydra/issues/257 ; also see #11221.

I used wolfssl for this patch, because it is a lot smaller than openssl so perhaps more suitable for a bootstrapping environment (only 300kb as opposed to about 3Mb for openssl), but if openssl (or libressl) is more desirable then it is fairly easy to change the patch accordingly. I've added myself as a maintainer of the wolfssl package (of course I'm happy to pass it on to someone else too).

Tested with:

```
NIX_PATH=nixpkgs=/path/to/my/local/nixpkgs/ nix-build /path/to/my/local/nixpkgs/pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
```

(Note that this takes a very long time to complete, a few hours on my machine.)

I've also successfully downloaded files over https with the new curl.

A note about the changes to unpack-bootstrap-tools.sh: for the test to complete, this script has to work on both the old bootstrap package as well as on the new bootstrap package. The old one does not have the wolfssl shared library, so there's an extra check to ensure that patchelf isn't run on a file that isn't present even if it is in the list.

cc @vcunat @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11287
base-commit: fe19d0a3273811549333f624d48d04a8dd406228
