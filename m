From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qutebrowser: fix youtube segfaults and certificate problems
Date: Sat, 16 Jan 2016 06:31:07 +0000
Message-ID: <12414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12414
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is PR #12295, now against staging.

Right now in master, qutebrowser segfaults when visiting youtube.  To sum up:
- There was a mismatch in the Qt plugins used (5.5 library vs. 5.4 plugins)
- In addition, there was a mismatch in the GStreamer plugins used (1.0 vs 0.10)
- But then, libsoup/glib-networking did not like the current `/etc/ssl/certs/ca-certificates.crt`, so I had to upgrade them as well (the reason for the mass-rebuild)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12414
base-commit: 2d0893088fff99e1c0c438ba7b4c42ac6769af75
