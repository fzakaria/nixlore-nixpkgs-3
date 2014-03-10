From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wpa_supplicant: Add patch to fix TLS / TTLS certificate verification
Date: Mon, 10 Mar 2014 16:12:46 +0000
Message-ID: <1913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1913
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch was added for wpa_supplicant 2.1 that verifies that AP
certificates are proper server certificates. Unfortunately this breaks
many deployed networks and this patch is removed in the git builds. This
patch reverts this behavior to the behavior of <= 2.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1913
base-commit: 356cdcd48e85ee185c5e85a2c54dc0d357a47c6c
