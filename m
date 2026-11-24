From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Tue, 24 Nov 2026 01:47:19 +0000
Message-ID: <584562.c7119447179@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7119447179
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124014719.mSo051pazMpsu0abX7ApXVXc35R1zcZ7RwUWRgtBRwM@z>

Similar results to @endgame on a newer Radeon (RX7900XT) under Wayland.

Sandbox refusal looks to be most closely related to: 
```
Sandbox refusal in .Compositor-wra: read access to /nix/store/nc0hbgkzl5lqjg8rp9inyzb4ix5113v1-mesa-26.3.1/share/vulkan/implicit_layer.d
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/93l9qhp0bqgz4nr359vsawvxpbh8x183-libdisplay-info-0.4.0/lib
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/5j2w6s0j5jnjdb07qcgka29lblnrszrf-systemd-minimal-libs-262/lib
```
and later
```
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/n11hi8n4bsfabppcvbx6bddl2s7bnknd-mesa-libgbm-26.1.3/lib
```

(n.b. I tweaked the above examples to remove not relevant loads (MangoHUD, OBS, etc.))
