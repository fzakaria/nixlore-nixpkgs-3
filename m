From: "mandeepsan" <mandeepsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sun, 29 Nov 2026 16:44:24 +0000
Message-ID: <584562.c7259139664@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7259139664
X-GitHub-Login: mandeepsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129164424.ZyoIIdE3GExMHgJ1iU_W9FCJvqiXtE5BgTrMepkS46w@z>

@schembriaiden  Retested the cached Ladybird `2026.48.1` build from `f66252e` on Debian 13 with Intel UHD 620 (`i915`), GNOME, and `nixGLIntel`, using a temporary profile and `LADYBIRD_SANDBOX_DEBUG=1`.

WebGL now renders the cube on `get.webgl.org`. Ladybird still shows “Pages are painted on the CPU, which can be slow.”

The previous `libgallium` read refusal and EGL initialization errors did not recur. The compositor still logged these path refusals:

```text
Sandbox refusal in .Compositor-wra: read access to /nix/store/4pagimvxqnx65d4ac72jyvzmq56yj3wy-mesa-26.3.1/share/drirc.d
Sandbox refusal in .Compositor-wra: metadata access to /nix/store/5yk9i4x442q0gi3xhjwlkmzq30m8dxmr-xgcc-16.2.0-libgcc/lib
```

It also logged `errno 38` for `statfs` and `errno 1` for `sched_setscheduler`, `sched_setaffinity`, and `setpriority`.
