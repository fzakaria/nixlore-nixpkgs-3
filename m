From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: modernize
Date: Fri, 01 Jan 2027 23:48:32 +0000
Message-ID: <610360.patch.a43278d89e0d@nixpkgs.nixlore.dev>
In-Reply-To: <610360@nixpkgs.nixlore.dev>
References: <610360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610360/commits/a43278d89e0d2c430c3ea7a895c7e3126eb310d3
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index cd1179bb9fea..31919b3faee5 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -8,20 +8,28 @@
 buildGoModule (finalAttrs: {
   pname = "unpoller";
   version = "5.6.3";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2/cRA/W+5L2l7IcpjagbxBjx+yNulMk4QhQYV9Pv0mU=";
   };
 
   vendorHash = "sha256-9B6Lhi7jWn5u2Iig3c49ky8kYaNlFiefIVwYdnOEsIo=";
 
   ldflags = [
-    "-w"
     "-s"
-    "-X golift.io/version.Version=${finalAttrs.version}"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+    "-X=main.builtBy=goreleaser"
+    "-X=golift.io/version.Version=${finalAttrs.version}"
+    "-X=golift.io/version.Branch=${finalAttrs.src.rev}"
+    "-X=golift.io/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X=golift.io/version.BuildUser=goreleaser"
+    "-X=golift.io/version.Revision=1"
   ];
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) unpoller; };
@@ -29,8 +37,9 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Collect ALL UniFi Controller, Site, Device & Client Data - Export to InfluxDB or Prometheus";
     homepage = "https://github.com/unpoller/unpoller";
-    changelog = "https://github.com/unpoller/unpoller/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/unpoller/unpoller/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Frostman ];
+    mainProgram = "unpoller";
   };
 })
