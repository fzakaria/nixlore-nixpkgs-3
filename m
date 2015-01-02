From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add package MJPG-streamer
Date: Fri, 02 Jan 2015 17:25:28 +0000
Message-ID: <5532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5532
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MJPG-streamer takes JPGs from Linux-UVC compatible webcams, filesystem or other input plugins and streams them as M-JPEG via HTTP to webbrowsers, VLC and other software. It is the successor of uvc-streamer, a Linux-UVC streaming application with Pan/Tilt.

MJPG-streamer does not have a configuration step (just a bare makefile), so `gspcav` support needed to be disabled by altering the `Makefile`.
Also MJPG-streamer is build using dynamically linked plugins. On ArchLinux these are placed in `/usr/lib/`, so the linker can always find these, here I've used the `-rpath` option and enabled `dontPatchELF`. Let me know if there is a better way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5532
base-commit: 68ab9b7958550ac8dd3baab473b41eba7859d1bd
