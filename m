From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Install libffmpegsumo.so.
Date: Tue, 07 Aug 2012 17:09:44 +0000
Message-ID: <91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused HTML5 video to not work because this shared library is loaded at runtime.

Unfortunately we can't use system ffmpeg yet, because upgrading would break builds of other packages, and it would result in a copy of ffmpeg laying around aswell, so we can defer this until we have fixed ffmpeg.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91
base-commit: cf3ea80e1f6c2ce063f06cdc60a0daa0f91da926
