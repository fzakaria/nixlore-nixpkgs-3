From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Tue, 02 Dec 2014 10:45:43 +0000
Message-ID: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to be a temporary change to prevent transient failures
in the installer tests. The change should be fine for most users since
systemd will automount swap devices as they appear to the system whether
they are defined or not.

Revert this change when upstream has fixed the swap bug causing the
transient failures starting in v217.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5202
base-commit: fad761979932a2c0a9308ac6932c2b92cc9d2843
