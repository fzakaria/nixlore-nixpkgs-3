From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 28 Dec 2014 20:35:16 +0000
Message-ID: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plain modprobe looks up the module dir by using the environment variable $MODULE_DIR, which typically points to `/run/current-system/kernel-modules/lib/modules`. But sudo drops environment variables (default setting) so that modprobe falls back to using /lib/modules... and fails.

https://github.com/NixOS/nixpkgs/pull/5466 suggested to fix this by making sudo preserve $MODULE_DIR, but it was voted down due to security concerns.

The real (safe) fix seems to be modifying the modprobe patch so that it tries the following paths, picking the first that exists: `$MODULE_DIR`, `/lib/modules`, `/run/current-system/kernel-modules/lib/modules` (or "booted-system"?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5492
