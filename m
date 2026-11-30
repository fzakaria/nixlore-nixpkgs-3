From: "mandeepsan" <mandeepsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 30 Nov 2026 11:38:22 +0000
Message-ID: <584562.c7277311254@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7277311254
X-GitHub-Login: mandeepsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130113822.L_Up-iU4rGMfR2AqPYmOV1aeNy9XT_qkwX0uvblBDV4@z>

@schembriaiden I tried the cached `f66252e` build again on Debian 13 in GNOME, this time running `nixGLIntel nixVulkanIntel` in that order. GPU painting works now. `about:support` shows `gpu_painting` as **Enabled** for the compositor, and the CPU-painting banner is gone.

The Vulkan loader picked my Intel UHD Graphics 620 (WHL GT2) with Mesa `26.3.1`. The earlier Vulkan and EGL initialization errors didn’t show up this time. The compositor still logged a read refusal for Mesa’s `share/drirc.d` and a metadata refusal for `libgcc/lib`.

Is there anything else you’d like me to test or share from the logs?
