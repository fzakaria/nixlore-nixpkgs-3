From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Updates.
Date: Sat, 05 Dec 2015 21:05:18 +0000
Message-ID: <11492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11492
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run Beta and Stable locally. Dev is surrently superseded by Stable so it doesn't matter much.
- Dev: 47.0.2508.0 -> 48.0.2564.22
- Beta: 46.0.2490.64 -> 48.0.2564.23
- Stable: 45.0.2454.101 -> 47.0.2526.73

Changed the SSL dependencies to the supported configuration on Linux (according to Torne @Freenode/#chromium-support).
- NSS is a dependency since it is used to access the ceritiface store.
- Dropped system OpenSSL support, the bundled BoringSSL is used.

This probably fixes issue #10555. Note that without this adjustment the build fails even.

Dropped unneeded old patches.

NOTE: I only tested this on top of nixpkgs-channels/nixos-15.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11492
base-commit: 59823208a6a4373d20e6d5ba7abbf4228c9638a6
