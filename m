From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/grub: update expected error wording
Date: Sat, 26 Sep 2026 14:53:38 +0000
Message-ID: <567181.patch.96f3308b06b9@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181/commits/96f3308b06b9d6715272db96a9cc2784797c67ee
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926145338.-uRJZEkTG9XDCkUEOSE3uGNogcc6wkU7QaZ6rk7Nmlc@z>

GRUB 2.16 changed the wording for invalid password errors.
Update our grub tests accordingly.

Co-authored-by: Cosima Neidahl <opna2608@protonmail.com>
---
 nixos/tests/grub/basic.nix           | 2 +-
 nixos/tests/grub/hashed-password.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/grub/basic.nix b/nixos/tests/grub/basic.nix
index 697681b1dc45..52ee57d89048 100644
--- a/nixos/tests/grub/basic.nix
+++ b/nixos/tests/grub/basic.nix
@@ -49,7 +49,7 @@
     grub_select_all_configurations()
     with subtest("Invalid credentials are rejected"):
         grub_login_as("wronguser", "wrongsecret")
-        machine.wait_for_console_text("access denied")
+        machine.wait_for_console_text("Authentication error")
 
     grub_select_all_configurations()
     with subtest("Valid credentials are accepted"):
diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
index 191468f8b69a..6157f3a72ac9 100644
--- a/nixos/tests/grub/hashed-password.nix
+++ b/nixos/tests/grub/hashed-password.nix
@@ -63,7 +63,7 @@
     grub_select_all_configurations()
     with subtest("Invalid hashedPassword credentials are rejected"):
         grub_login_as("bob", "wrongsecret")
-        machine.wait_for_console_text("access denied")
+        machine.wait_for_console_text("Authentication error")
 
     grub_select_all_configurations()
     with subtest("Valid hashedPassword credentials are accepted"):
