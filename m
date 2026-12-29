From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/*: enable systemd withRemote in journal upload tests
Date: Tue, 29 Dec 2026 12:28:02 +0000
Message-ID: <608913.patch.09430c8a4dce@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/09430c8a4dcead93c25319fda284d1d27a052ab0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-journal-gateway.nix                | 1 +
 nixos/tests/systemd-journal-upload.nix                 | 2 ++
 nixos/tests/victorialogs/remote-write-with-vlagent.nix | 1 +
 3 files changed, 4 insertions(+)

diff --git a/nixos/tests/systemd-journal-gateway.nix b/nixos/tests/systemd-journal-gateway.nix
index 17b454d9595e..61066c1fe859 100644
--- a/nixos/tests/systemd-journal-gateway.nix
+++ b/nixos/tests/systemd-journal-gateway.nix
@@ -9,6 +9,7 @@
 
   # Named client for coherence with the systemd-journal-upload test.
   nodes.client = {
+    systemd.package = pkgs.systemd.override { withRemote = true; };
     services.journald.gateway.enable = true;
   };
 
diff --git a/nixos/tests/systemd-journal-upload.nix b/nixos/tests/systemd-journal-upload.nix
index f01ed17019f8..491f8cf9ae15 100644
--- a/nixos/tests/systemd-journal-upload.nix
+++ b/nixos/tests/systemd-journal-upload.nix
@@ -15,6 +15,7 @@
   nodes.server =
     { lib, nodes, ... }:
     {
+      systemd.package = pkgs.systemd.override { withRemote = true; };
 
       services.journald.remote = {
         enable = true;
@@ -70,6 +71,7 @@
         "client.key.pem"
         "ca.cert.pem"
       ];
+      systemd.package = pkgs.systemd.override { withRemote = true; };
       services.journald.upload = {
         enable = true;
         settings.Upload = {
diff --git a/nixos/tests/victorialogs/remote-write-with-vlagent.nix b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
index 115ce2665743..6fdba28116ff 100644
--- a/nixos/tests/victorialogs/remote-write-with-vlagent.nix
+++ b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
@@ -32,6 +32,7 @@ in
         };
       };
 
+      systemd.package = pkgs.systemd.override { withRemote = true; };
       services.journald.upload = {
         enable = true;
         settings = {
