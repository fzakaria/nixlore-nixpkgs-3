From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use feh only as a fallback if the xserver is actually enabled.
Date: Tue, 04 Mar 2014 16:43:12 +0000
Message-ID: <1880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1880
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise feh is installed even though no xserver is available. It would be better to check in addition if the desktop manager is enabled (so that feh isn't installed if no desktop manager is enabled at all), but I don't think there is a reliable way to check this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1880
base-commit: 25476fe25afa569121bc28af1f84e93d9b734308
