From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Make it start
Date: Mon, 30 Sep 2019 13:51:04 +0000
Message-ID: <70058.patch.33d36a5bcbb9@nixpkgs.nixlore.dev>
In-Reply-To: <70058@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058/commits/33d36a5bcbb9024b7946ed63e5227ee449c14cc6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/language-server.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/python/language-server.nix b/pkgs/misc/vscode-extensions/python/language-server.nix
index 6df6637f37c7..db6877d4d530 100644
--- a/pkgs/misc/vscode-extensions/python/language-server.nix
+++ b/pkgs/misc/vscode-extensions/python/language-server.nix
@@ -1,4 +1,6 @@
-{ fetchurl, extractNuGet, arch }:
+{ gcc-unwrapped, curl, fetchurl, extractNuGet, arch, autoPatchelfHook, unzip
+, lttng-ust
+}:
 let
 
   languageServerSha256 = {
@@ -11,13 +13,11 @@ in
     name = "Python-Language-Server";
     version = "0.4.24";
 
+    buildInputs = [ autoPatchelfHook curl unzip gcc-unwrapped.lib lttng-ust ];
     src = fetchurl {
       url = "https://pvsc.azureedge.net/python-language-server-stable/${name}-${arch}.${version}.nupkg";
       sha256 = languageServerSha256;
     };
 
-    preInstall = ''
-      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" Microsoft.Python.LanguageServer
-    '';
   }
 
