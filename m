From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/systemd-journald-{upload,gateway}: enable systemd withRemote
Date: Tue, 29 Dec 2026 12:28:02 +0000
Message-ID: <608913.patch.967e3dd77096@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/967e3dd77096a6b7686c7a11476e72c6e9caa2f8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229122802.xf9ft4l-iKpt_DM4sXgaM6_mvI2LJuFHA-iYNaTv-vw@z>

---
 nixos/tests/systemd-journal-gateway.nix | 1 +
 nixos/tests/systemd-journal-upload.nix  | 2 ++
 2 files changed, 3 insertions(+)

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
