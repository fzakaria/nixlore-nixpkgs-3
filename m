From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: fix rpath
Date: Thu, 21 Nov 2019 01:24:28 +0000
Message-ID: <73845.patch.a7ea3cef1b52@nixpkgs.nixlore.dev>
In-Reply-To: <73845@nixpkgs.nixlore.dev>
References: <73845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73845/commits/a7ea3cef1b52929335a035a783e8930752a33b51
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 00f97f373072..241ce40cce8a 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -52,6 +52,12 @@ in vscode-utils.buildVscodeMarketplaceExtension {
     lttng-ust
   ];
 
+  # a few shared libraries use dlopen
+  runtimeDependencies = [
+    icu
+    openssl
+  ];
+
   nativeBuildInputs = [
     autoPatchelfHook
   ];
