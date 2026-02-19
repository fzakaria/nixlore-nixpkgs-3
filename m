From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 19 Feb 2026 13:04:14 +0000
Message-ID: <475318.c3927170122@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3927170122
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260219130414.cBh69fxnNpU4tEf_EK0W33puOVnbSf8n-RHZ-C7KGfc@z>

```diff
-      extraBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-        apple-sdk_15
-      ];
+      extraBuildInputs = (lib.optionals stdenv.hostPlatform.isDarwin [
+        apple-sdk_15
+      ]) ++ [
+        pciutils # libpci
+        libglvnd # libEGL
+      ];
```
And then I try to run the `glxtest` binary. I get the same result in every package:
```
WARNING
libpci missing
WARNING
libEGL missing
ERROR
libGL.so.1 missing
```
which, given WebGPU and hardware acceleration _do_ work in the other two, would likely mean that this is a complete red herring and I have no idea what I'm doing. TBH I don't really fully understand how things are being linked in this package so possibly just adding packages to the build inputs doesn't even do anything. The worst part is I can't just blame Nvidia for this as usual when GPU related things go wrong because it's the same on my laptop (which is actually Intel, not AMD apparently)
