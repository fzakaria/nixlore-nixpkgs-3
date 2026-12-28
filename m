From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.galene.stream: reduce sleep usage
Date: Mon, 28 Dec 2026 12:08:03 +0000
Message-ID: <608441.patch.24d82a8ce9bc@nixpkgs.nixlore.dev>
In-Reply-To: <608441@nixpkgs.nixlore.dev>
References: <608441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608441/commits/24d82a8ce9bc0bb1b8cef114ff12157824cf186e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it less flaky, as fixed 5s sleeps after pressing F5 and
Return could race with Firefox page loads, causing Esc to abort loading
and leave a blank screen.

Assisted-by: Antigravity (Gemini 4 Hydrogen High)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/galene.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index 59415e02d9e4..0ce500757d09 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -331,14 +331,14 @@ in
             # Reload the page, else the stream feed label doesn't show up
             # TODO: figure out why
             machine.send_key("f5")
-            machine.sleep(5)
+            machine.sleep(2)
+            machine.wait_for_text(r"(Galène|Username|Password|Connect)")
 
             # Log in as anon
             machine.send_key("ret")
-            machine.sleep(5)
+            machine.wait_for_text(r"(anon|bot)")
             # Close "Remember credentials?" FF prompt
             machine.send_key("esc")
-            machine.sleep(5)
 
             # Look for stream
             machine.wait_for_text("${galeneStreamFeedLabel}")
