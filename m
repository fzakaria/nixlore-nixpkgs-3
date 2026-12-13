From: =?utf-8?q?Luciano_Pi=C3=B1ol?= <97205367+lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: disable ACPI_TINY_POWER_BUTTON
Date: Sun, 13 Dec 2026 23:21:31 +0000
Message-ID: <602114.patch.07b2544338e0@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/07b2544338e0e29e791ef0036c21002d40ddf2e4
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tiny power button driver is an alternative to ACPI_BUTTON
(drivers/acpi/Kconfig: "depends on !ACPI_BUTTON"). Kconfig's three-valued
logic still allows both to be built as modules, and that is what the generated
config ships:

    CONFIG_ACPI_BUTTON=m
    CONFIG_ACPI_TINY_POWER_BUTTON=m

Both modules then match the same ACPI fixed-event power button on the platform
bus and the winner is decided by module load order. When the tiny driver wins,
it reports the firmware's power-button event to PID 1 with SIGRTMIN+4, which
includes events seen on s2idle resume, so the machine powers off mid-resume
(NixOS/nixpkgs#577729).

NixOS handles the power key through ACPI_BUTTON and logind, so the tiny variant
is dead weight here; opting out makes the module set deterministic and lets
affected users drop their local workarounds.

Assisted-by: gentle-pi (deepseek-v4-flash)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 133d4a7c4b50..cb0f91351176 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -135,6 +135,10 @@ let
       # APEI Generic Hardware Error Source
       ACPI_APEI_GHES = (option yes);
 
+      # Competing driver for the same power button as ACPI_BUTTON; it powers
+      # the machine off mid-s2idle-resume (NixOS/nixpkgs#577729).
+      ACPI_TINY_POWER_BUTTON = no;
+
       # Without this, on some hardware the kernel fails at some
       # point after the EFI stub has executed but before a console
       # is set up. Regardless, it's good to have the extra debug
