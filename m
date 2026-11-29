From: "CoderDayton" <CoderDayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sun, 29 Nov 2026 18:22:54 +0000
Message-ID: <595036.r6104174799@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#pullrequestreview-6104174799
X-GitHub-Login: CoderDayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129182254.nVPE5VnILfvLSZnJB7V4-lJrW5zY1fFTJma3FP4Du0g@z>

A few things I noticed comparing this with our packaging/nix/package.nix. It builds as is, so none of these are blocking.

1. Use the pinned Vulkan-Headers submodule instead of nixpkgs' vulkan-headers. v0.5.5 pins 1.4.356, while nixpkgs is at 1.4.363 and will keep moving:

```diff
   src = fetchFromGitHub {
     owner = "CoderDayton";
     repo = "nightcap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XcOjHjJahXudeiIZswh8utAvpW42tBFoC/luDeqsOLc=";
+    fetchSubmodules = true;
+    hash = lib.fakeHash;
   };
-
-  preConfigure = ''
-    rm -rf third_party/Vulkan-Headers
-    cp -r --no-preserve=mode ${vulkan-headers.src} third_party/Vulkan-Headers
-  '';
```

2. With __structuredAttrs, a top-level NIX_CFLAGS_COMPILE isn't exported, so it should go under env:

```diff
-  NIX_CFLAGS_COMPILE = "-I${libutf8proc}/include/libutf8proc";
+  env.NIX_CFLAGS_COMPILE = "-I${libutf8proc}/include/libutf8proc";
```

3. The fixupPhase override skips the standard fixup (strip, RPATH shrinking, patchShebangs). It can be dropped, since nixpkgs doesn't install license files:

```diff
-  fixupPhase = ''
-    install -Dm644 ${finalAttrs.src}/LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
-  '';
```

4. Nightcap is Linux only, so platforms.unix would make Hydra try darwin:

```diff
-  meta = with lib; {
+  meta = {
     ...
-    license = licenses.asl20;
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
```

Smaller: repo = "nightcap" reads clearer than "${finalAttrs.pname}". I've made the same fixup and platforms fixes in our package.nix.
