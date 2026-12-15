From: "GooDAnDReaDY" <GooDAnDReaDY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] voicedeck: init at 0.2.7
Date: Tue, 15 Dec 2026 13:50:29 +0000
Message-ID: <602780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602780
X-GitHub-Login: GooDAnDReaDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215135029.l6XPjQ9ejJdO7cACOgcstEEqnzSpc-xiGH4nNlnR-6U@z>

Adds VoiceDeck, a local-first voice-to-text desktop app for Windows and Linux.

- Upstream: https://github.com/GooDAnDReaDY/VoiceDeck
- License: GPL-3.0-or-later

Builds from source using `cargo-tauri.hook` (Rust/Tauri, React frontend via `fetchNpmDeps`, C++ speech engine via CMake/Ninja) instead of wrapping the upstream AppImage. The bundled speech engine is built with a portable x86-64 baseline (`-DGGML_NATIVE=OFF -DGGML_AVX2=OFF -DGGML_FMA=OFF -DGGML_BMI2=OFF -DGGML_AVX512=OFF`).

Includes the upstream fresh-profile startup fix (`a566d81`, first release 0.2.8): `get_history_stats` returned `{}` without `history.jsonl`, which crashed the Studio frontend on first run.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602780
base-commit: e6af551ea4c3305446e02a1b23a2870885343e3e
