From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Mon, 12 Oct 2026 19:29:39 +0000
Message-ID: <567181.r5495173318@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#pullrequestreview-5495173318
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012192939.98q03rHGyEPKloB-z_EKyQbn24RFudZFXie7gXRapCQ@z>

Changes requested.

(currently checking all the VM tests for GRUB, see #573302 for getting some of them to actually run when building `grub2.passthru.tests`)

https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/0c2822769ea1060c6668577d671205d4c67f6cf0 requires a change to our tests:

```patch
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
```
