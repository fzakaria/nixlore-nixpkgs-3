From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added config options for systemd-coredump functionality.
Date: Thu, 05 Feb 2015 08:58:00 +0000
Message-ID: <6168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6168
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds simple support for configuring the management of core dumps through systemd to the NixOS config. I was debugging a systemd service with a segmentation fault when I noticed that /etc/systemd/coredump.conf isn't configurable through NixOS. This feature is helpful as systemd can place core dumps in a central location and rotate them as needed.

I left the default as systemd core dumps disabled, which is the current behavior. Limits still have to be set separately, which I believe is appropriate considering core dumps can be a security risk on sensitive systems.

I would have added the explicit --enable-coredump flag to the systemd configure flags, but decided against it when Nix started rebuilding Chromium etc. Someone might want to un-comment it at a later time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6168
base-commit: d8dab38fda0e48b31edc6fdd88ebfb1ad08c5105
