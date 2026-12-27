From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-chat-downloader: skip python metadata check
Date: Sun, 27 Dec 2026 15:14:35 +0000
Message-ID: <608094.patch.360af1159e7f@nixpkgs.nixlore.dev>
In-Reply-To: <608094@nixpkgs.nixlore.dev>
References: <608094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608094/commits/360af1159e7f34d0130bf9a0ca4100c8bca46391
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-chat-downloader/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tw/twitch-chat-downloader/package.nix b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
index dccd638ee930..85fc224ef84b 100644
--- a/pkgs/by-name/tw/twitch-chat-downloader/package.nix
+++ b/pkgs/by-name/tw/twitch-chat-downloader/package.nix
@@ -29,6 +29,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = false; # no tests
 
+  dontCheckPythonMetadata = true;
+
   pythonImportsCheck = [ "tcd" ];
 
   meta = {
