From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openal-soft: Add PulseAudio backend, make non-OSS backends work.
Date: Sun, 15 Jun 2014 09:51:54 +0000
Message-ID: <2947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2947
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added PulseAudio backend support.
- Made ALSA and PulseAudio backends optional.
- Made ALSA and PulseAudio backends actually work by adding to NIX_LDFLAGS (because package uses dlopen).

TEST: Tested all 3 backends (OSS, ALSA, PulseAudio) using openal-info and my upcoming Warzone 2100 update, by selecting the backend in .alsoftrc. It also works without .alsoftrc (I think it first tries pulse then alsa then oss).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2947
base-commit: c0cdfccaf8d3c736522d97ed2edede5e6edb67b9
