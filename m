From: "Karol Chmist" <karol@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add warning about enabling gnome-keyring for protonmail-bridge
Date: Thu, 16 Aug 2018 09:07:15 +0000
Message-ID: <45108.patch.9058c042e3ea@nixpkgs.nixlore.dev>
In-Reply-To: <45108@nixpkgs.nixlore.dev>
References: <45108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45108/commits/9058c042e3eafc1ce4f84e34450f63f4305b58bc
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonmail-bridge/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
index 2c13cc23b014..a4a127db73bf 100644
--- a/pkgs/applications/networking/protonmail-bridge/default.nix
+++ b/pkgs/applications/networking/protonmail-bridge/default.nix
@@ -6,7 +6,9 @@ let
 
   description = ''
     An application that runs on your computer in the background and seamlessly encrypts
-    and decrypts your mail as it enters and leaves your computer
+    and decrypts your mail as it enters and leaves your computer.
+
+    To work, gnome-keyring service must be enabled.
   '';
 
   desktopItem = makeDesktopItem {
