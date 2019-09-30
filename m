From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.mpls: patch the interpreter
Date: Mon, 30 Sep 2019 13:51:03 +0000
Message-ID: <70058.patch.2bd4abf54de1@nixpkgs.nixlore.dev>
In-Reply-To: <70058@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058/commits/2bd4abf54de184ba5494b8bbd4af69904b8f7352
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/language-server.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/python/language-server.nix b/pkgs/misc/vscode-extensions/python/language-server.nix
index ef9df32f9f7b..6df6637f37c7 100644
--- a/pkgs/misc/vscode-extensions/python/language-server.nix
+++ b/pkgs/misc/vscode-extensions/python/language-server.nix
@@ -15,5 +15,9 @@ in
       url = "https://pvsc.azureedge.net/python-language-server-stable/${name}-${arch}.${version}.nupkg";
       sha256 = languageServerSha256;
     };
+
+    preInstall = ''
+      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" Microsoft.Python.LanguageServer
+    '';
   }
 
