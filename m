From: "mandeepsan" <mandeepsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sun, 29 Nov 2026 14:14:18 +0000
Message-ID: <584562.c7257147560@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7257147560
X-GitHub-Login: mandeepsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129141418.7QkKh6Mz_KuoGjwEYCodMXlWL8gioVx4pbKsnF6JfyM@z>

I tested the cached `x86_64-linux` build of Ladybird `2026.48.1` for PR head `4054f48` on Debian 13 with Intel UHD 620 (`i915`), launched through `nixGLIntel`.

The browser opens from GNOME and shows the CPU-painting banner. In a separate headless WebGL pixel test with a temporary profile, `getContext("webgl")` returned `null`. ANGLE logged `Failed to get system egl display`, followed by `Compositor: Failed to initialize EGL`.

The previous nixpkgs build (`0-unstable-2026-11-01`) also failed the same test, with `Could not dlopen native EGL: libEGL.so.1`. Adding `nixVulkanIntel` to the PR build still failed and also logged `vkCreateInstance returned -9`.
