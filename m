From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ensure dbus detects new services
Date: Fri, 02 Dec 2016 22:42:15 +0000
Message-ID: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the dbus introduction:

> The service files go into a directory indicated in a <servicedir>
> block in the bus' configuration file; the default location is
> /usr/share/dbus-1/services/. If you add service files while the bus is
> running, the bus daemon will notice and read them without any further
> prodding.

This patch sets <servicedir>'s to /run/current-system/sw/... and bundles
all the provided dbus schemas in that location. System updates are
automatically catched by dbus.

Fixes #19034.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20871
base-commit: 575afe3fa7b65e92afa4beab026af52d2d35e83b
