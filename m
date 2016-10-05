From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/audit: don't try disabling audit if disabled in kernel
Date: Wed, 05 Oct 2016 15:05:37 +0000
Message-ID: <19263.patch.511c113dac48@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/511c113dac4857ec097aa7f2b6ba4729102050cf
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/audit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
index ebfe594d0c71..95f8696c6422 100644
--- a/nixos/modules/security/audit.nix
+++ b/nixos/modules/security/audit.nix
@@ -14,6 +14,7 @@ let
 
   disableScript = pkgs.writeScript "audit-disable" ''
     #!${pkgs.stdenv.shell} -eu
+    grep audit=0 /proc/cmdline && exit 0
     # Explicitly disable everything, as otherwise journald might start it.
     auditctl -D
     auditctl -e 0 -a task,never
