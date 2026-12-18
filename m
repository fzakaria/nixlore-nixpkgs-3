From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.crewai: skip flaky tests
Date: Fri, 18 Dec 2026 13:10:14 +0000
Message-ID: <604207.patch.9f764cbbb7cc@nixpkgs.nixlore.dev>
In-Reply-To: <604207@nixpkgs.nixlore.dev>
References: <604207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604207/commits/9f764cbbb7cc2401a391e961e87db94698df84bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 30ae8790fef3..7dc373456c5b 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -607,6 +607,10 @@ buildPythonPackage (finalAttrs: {
     # Flaky (event order)
     "test_conversational_turn_emits_message_and_route_events"
     "test_same_identifier_creates_new_versions_and_emits_events"
+
+    # Flaky: checkpoints are ordered by file mtime, which can tie when written in quick succession
+    "TestConversationalFlowCheckpoint"
+    "TestRestoreContinuity"
   ];
 
   nativeCheckInputs = [
