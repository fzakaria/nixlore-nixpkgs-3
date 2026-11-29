From: "mandeepsan" <mandeepsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sun, 29 Nov 2026 14:43:24 +0000
Message-ID: <584562.c7257525218@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7257525218
X-GitHub-Login: mandeepsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129144324.ts528YEhUWa5rBwBuJaNWZJfYRBwcOMwBXj35kl5j0U@z>

@schembriaiden  I tried `get.webgl.org` in my graphical GNOME session on Debian 13 with Intel UHD 620 (`i915`), using the same cached `2026.48.1` build (`4054f48`) through `nixGLIntel`, with `--temporary-profile` and `LADYBIRD_SANDBOX_DEBUG=1` like you asked me to do.

The cube never appeared. The page reported that WebGL was disabled or unavailable, and Ladybird showed the CPU-painting banner. I’ve attached a screenshot. These are the compositor refusals immediately before the EGL error:

```text
Sandbox refusal in .Compositor-wra: read access to /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/lib/libgallium-26.3.1.so
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/a3ll6ys0alf50cznrfcjz7iymh0kqwxa-libdrm-2.4.134/lib
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/8bsy6rcf1yybx73sx2fsxm0v6niscgw0-mesa-libgbm-26.1.3/lib
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/5yk9i4x442q0gi3xhjwlkmzq30m8dxmr-xgcc-16.2.0-libgcc/lib
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
44370.517 Compositor(97469): Failed to initialize EGL
```

Please let me know if you want me to do anything else.
