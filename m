From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: request Wayland activation for the desktop entry
Date: Tue, 29 Dec 2026 21:36:06 +0000
Message-ID: <609136.patch.b6cecfc684af@nixpkgs.nixlore.dev>
In-Reply-To: <609136@nixpkgs.nixlore.dev>
References: <609136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609136/commits/b6cecfc684af27c8373790043fcd5027259af0cb
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9d364c58d63c..72429d8c4b2d 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -294,6 +294,7 @@ stdenv.mkDerivation (
         exec = "t3code-desktop %U";
         terminal = false;
         icon = "t3code";
+        startupNotify = true;
         startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
         mimeTypes = [ "x-scheme-handler/t3code" ];
