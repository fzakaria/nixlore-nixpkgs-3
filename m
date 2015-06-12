From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] gmp6: Fix build on ARM
Date: Fri, 12 Jun 2015 10:26:51 +0000
Message-ID: <8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8307
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config.guess script is borked; it seems to determine a machine type
of `neon neon neon neon-unknown-linux-gnueabihf` on a quad-core machine:

```
checking build system type... Invalid configuration `neon': machine `neon' not recognized
configure: error: /nix/store/bafimhdj1yaxj6m1hvq7wvhwwizc939x-bootstrap-tools/bin/sh ./config.sub neon
neon
neon
neon-unknown-linux-gnueabihf failed
builder for ‘/nix/store/1npm2358bpvclj5w7fqjjwg72vbb0d79-gmp-6.0.0a.drv’ failed with exit code 1
```

Set the machine type explicitly to fix the build an avoid the impurity
of peeking at the build machine's CPU as well.

cc @wkennington: this is now needed to build stdenv on ARM after 370fc79b948438694dc4767570afe43c5b1fb7c4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8307
base-commit: dce591e0b8f99322b2063940c39c892cb03e6d27
