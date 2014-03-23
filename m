From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: install icudtl.dat when present
Date: Sun, 23 Mar 2014 17:51:28 +0000
Message-ID: <2016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2016
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version >=34, the file icudtl.dat is mmap'd at runtime rather than
compiled into the chromium executable. It should reside in the same
directory as the executable.

(This fixes a crash at runtime with `chromiumBeta` and `chromiumDev`.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2016
base-commit: eb2992a4c79396e22dddd8e24efe3cf9df5d31f8
