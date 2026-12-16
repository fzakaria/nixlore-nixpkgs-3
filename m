From: "tiago80673" <tiago80673@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotifast: point Soloist at PipeWire's config
Date: Wed, 16 Dec 2026 18:10:06 +0000
Message-ID: <603316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603316
X-GitHub-Login: tiago80673
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216181006.u4wjSpfOdXMkS37A6W9cLsg6tFo9Axg_p_ijJ0Ndt3I@z>


Soloist is Spotify's closed-source player binary, which Spotifast downloads at runtime. It only enables its PipeWire driver if it finds `client.conf` in `$PIPEWIRE_CONFIG_DIR`, `/usr/share/pipewire` or `/etc/pipewire`. NixOS has none of these, so Soloist falls back to libpulse and ignores the `--pipewire-device` that Spotifast passes it. Its stream then goes to the default sink and bypasses Spotifast's processing sink, so the equalizer, balance and visualizers get no audio. This is upstream crmne/spotifast#1347; the reporter there is also on NixOS.

The wrapper now uses `--set-default` to point `PIPEWIRE_CONFIG_DIR` at the packaged PipeWire config, so users can still override it. Side effect: Spotifast's own PipeWire connection also reads only that directory, which means `client.conf.d` drop-ins in `/etc/pipewire` and `~/.config/pipewire` are skipped for this app.

Tested on NixOS 26.11 (x86_64-linux, PipeWire 1.6.12, WirePlumber 0.5.19) by building this change on nixos-unstable and running `result/bin/spotifast` with Soloist as the player:

- Before: Soloist's process maps `libpulse.so`, its `spotify` stream (`client.api = pipewire-pulse`) goes straight to the hardware sink, Spotifast's log reports `0 frames in` for the processing sink, and the EQ, balance and visualizers do nothing.
- After: Soloist maps libpipewire and no libpulse, its stream is a native PipeWire client linked into `spotifast.soloist.<id>`, the processing sink's output reaches the hardware sink, and the EQ and visualizers respond.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Ran `nixpkgs-review` on this PR
- [x] Fits CONTRIBUTING.md

This PR was written with help from an LLM (Claude); I've reviewed and tested the change.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603316
base-commit: 8a2c4302d31727d457cf774e96e9bf21be1ecea3
