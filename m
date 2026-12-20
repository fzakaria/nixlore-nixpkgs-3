From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: set mainProgram for DHCP and SLAAC tools
Date: Sun, 20 Dec 2026 05:38:46 +0000
Message-ID: <604943.patch.c3bc0632c6f3@nixpkgs.nixlore.dev>
In-Reply-To: <604943@nixpkgs.nixlore.dev>
References: <604943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604943/commits/c3bc0632c6f3523a793ee6be9635bdaf472d4f86
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix | 1 +
 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix   | 2 ++
 pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix     | 1 +
 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix       | 2 ++
 4 files changed, 6 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
index dff762ab7580..c04c3ea8947d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
@@ -4,4 +4,5 @@ mkDerivation {
 
   extraPaths = [ "sbin/dhcpleased" ];
 
+  meta.mainProgram = "dhcpleasectl";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
index 5431e89c6c2a..1be66af1f080 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
@@ -12,4 +12,6 @@ mkDerivation {
 
   buildInputs = [ libevent ];
   extraNativeBuildInputs = [ byacc ];
+
+  meta.mainProgram = "dhcpleased";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
index 89f7d8c3328d..0d90ef237168 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
@@ -4,4 +4,5 @@ mkDerivation {
 
   extraPaths = [ "sbin/slaacd" ];
 
+  meta.mainProgram = "slaacctl";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
index aa74b40de9e2..8a3490f4fe65 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
@@ -12,4 +12,6 @@ mkDerivation {
 
   buildInputs = [ libevent ];
   extraNativeBuildInputs = [ byacc ];
+
+  meta.mainProgram = "slaacd";
 }
