From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] power-management: Don't enable acpid.
Date: Sat, 15 Mar 2014 11:34:58 +0000
Message-ID: <1962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1962
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running acpid along with systemd will cause double handling of acpi events. If user wants acpid to run shell scripts for acpi events, he can still enable it and configure it appropriately.

This change will "break" some installations, in a sense that the power buttons may stop responding while user is logged in. The issue is the default value of

`services.xserver.displayManager.desktopManagerHandlesLidAndPower = true;`

which will inhibit systemd from handling power buttons while a desktop session is running. Before this change acpid would handle the events while user is logged in (so closing lid would still suspend). But while user was logged out, the suspend would indeed happen twice.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1962
base-commit: ec0116f99d47f3ae08b843b6a48eb2973c4b0ca1
