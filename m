From: "dezige131" <103154870+dezige131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: set startupWMClass and startupNotify in desktop item
Date: Tue, 29 Dec 2026 06:27:43 +0000
Message-ID: <608824.patch.4def5b9a80e1@nixpkgs.nixlore.dev>
In-Reply-To: <608824@nixpkgs.nixlore.dev>
References: <608824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608824/commits/4def5b9a80e1f3e1a598640bd7c7a0f1da5ba0a1
X-GitHub-Login: dezige131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/pi/piliplus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 698ce537ac14..5854fc6cf458 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -147,6 +147,8 @@ flutter.buildFlutterApplication {
       exec = "piliplus";
       icon = "piliplus";
       desktopName = "PiliPlus";
+      startupWMClass = "com.example.piliplus";
+      startupNotify = true;
       categories = [
         "Video"
         "AudioVideo"
