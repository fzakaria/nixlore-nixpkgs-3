From: "init0-lux" <init0-lux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediawriter: enable KDE desktop styling for Qt Quick controls
Date: Sat, 02 Jan 2027 17:21:49 +0000
Message-ID: <610689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610689
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #595030.

Fedora Media Writer currently falls back to Fusion on Plasma because its wrapper does not include the QML modules required by org.kde.desktop. Adding wrapped Kirigami to buildInputs lets wrapQtAppsHook propagate the required QML paths for Kirigami, qqc2-desktop-style and Sonnet.

This keeps Fusion usable while allowing Breeze and KDE desktop controls to render correctly.

Tested on x86_64-linux with:
- Stock MediaWriter and patched MediaWriter
- Plasma-style environment and generic environment
- Explicit Breeze and Fusion overrides
- QML import tracing
- Negative controls removing Kirigami, qqc2-desktop-style and Sonnet
- nix-build -A mediawriter
- nixfmt --check
- git diff --check
The reporter’s overlay was used as the starting hypothesis and credited through the issue reference.

Known limitations:
1. The runtime closure increases by approximately 203 MiB.
2. Niri and Wayland were not tested directly.

Assisted-by: OpenAI Codex (GPT-6)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610689
base-commit: 8583e9ed2963d87674459dc56291a13808ad356b
