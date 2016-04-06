From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd service: enable systemd-remount-fs in containers
Date: Wed, 06 Apr 2016 03:37:03 +0000
Message-ID: <14486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14486
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling this service in containers precludes setting custom options for e.g., /proc.  For context, see discussion at https://github.com/NixOS/nixpkgs/pull/14372.

All the service does is remount / and API file systems using options found in /etc/fstab (if any are set), so there shouldn't be any downsides to running this within a container.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14486
base-commit: 76ad245b8ed363019e00ebdd848f97e37a487337
