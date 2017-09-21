From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] Delete old acpid line
Date: Thu, 21 Sep 2017 06:10:30 +0000
Message-ID: <29628.patch.2d19d48a3ee7@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/2d19d48a3ee75062231f13bab1e1a84403bced21
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/linuxkit-builder/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index d2d6369e7214..58214084edb2 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -217,8 +217,6 @@ stage2Init = let
     cat ${script_poweroff} > /etc/acpi/PWRF/00000080
     chmod +x /etc/acpi/PWRF/00000080
 
-    # ${pkgsLinux.acpid}/bin/acpid -d
-
     ${pkgsLinux.openssh}/bin/sshd -e -f ${sshdConfig}
 
     ${pkgsLinux.go-vpnkit}/bin/vpnkit-forwarder &
