From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Revert "Remove spurious call to patchPhase."
Date: Mon, 20 Feb 2017 20:28:51 +0000
Message-ID: <23024.patch.a03ff825b3da@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024/commits/a03ff825b3da913e4b1d1e09073e2524d6248dba
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9a12461586d8e4428c3093aaca407e79baa84f7a.
---
 pkgs/tools/virtualization/cloud-init/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index 303c155422f5..2b62e443e565 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -20,6 +20,8 @@ in pythonPackages.buildPythonApplication rec {
       --replace /etc $out/etc \
       --replace /lib/systemd $out/lib/systemd \
       --replace 'self.init_system = ""' 'self.init_system = "systemd"'
+
+    patchPhase
     '';
 
   propagatedBuildInputs = with pythonPackages; [ cheetah jinja2 prettytable
