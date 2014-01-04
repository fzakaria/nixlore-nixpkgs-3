From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] poppler-glib.pc has ${includedir}/poppler in cflags
Date: Sat, 04 Jan 2014 14:29:33 +0000
Message-ID: <1458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1458
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programs/libraries that depends on poppler-glib often assumes the base directory of poppler-glib is under the base directory of poppler, and thus does not work for nixos setup. 
By adding (poppler-glib base)/include/poppler in include path in cflags in pkg-config, this cures missing header problems. This was tested with haskell binding for poppler library.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1458
base-commit: 30ddb92a2ddac6421182f4f494303aed921580c3
