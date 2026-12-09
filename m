From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anomaly-hex: 3.4.0 -> 3.9.1
Date: Wed, 09 Dec 2026 10:50:06 +0000
Message-ID: <595970.c7548563866@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#issuecomment-7548563866
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209105006.-qMoShW_f6uXvCEx3GFGUhjf8OgGc-b27s3rNaSErHc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595970`
Commit: `9955b0c4ba19985a7f3489d15f3e390652ed420f`

---
### `x86_64-linux`

  ✅ 1 package built:

- anomaly-hex

Smoke test on `x86_64-linux` (NixOS, Hyprland/Wayland), running `hex service` with the same environment as my usual user service:

- `hex status` reports Hex 3.7.0, listener running, permissions ready
- `hex window show` opens the window; no dlopen, font or panic errors in the log, and libX11/libxcb are loaded
- `hex transcribe` on a short speech sample returns the expected text

Not tested: live microphone dictation. My mic isn't available on this machine right now, and 3.4.0 fails the same way, so that's unrelated to this PR.
