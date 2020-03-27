From: "ZerataX" <mail@zera.tax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xaver.clang-format init at 1.9.0
Date: Fri, 27 Mar 2020 23:09:21 +0000
Message-ID: <83541.patch.23accc52305f@nixpkgs.nixlore.dev>
In-Reply-To: <83541@nixpkgs.nixlore.dev>
References: <83541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83541/commits/23accc52305fe5d2108078ddca8fa70cdcb978aa
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++++
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 241646310191..d3688df592e3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8285,6 +8285,12 @@
     githubId = 474343;
     name = "Xavier Zwirtz";
   };
+  zeratax = {
+    email = "mail@zera.tax";
+    github = "ZerataX";
+    githubId = 5024958;
+    name = "Jona Abdinghoff";
+  };
 }
 
   
diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index b4ec1d2d6968..0d7a258afc74 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -188,6 +188,18 @@ in
     };
   };
 
+  xaver.clang-format = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "clang-format";
+      publisher = "xaver";
+      version = "1.9.0";
+      sha256 = "abd0ef9176eff864f278c548c944032b8f4d8ec97d9ac6e7383d60c92e258c2f";
+    };
+    meta = with stdenv.lib; {
+      license = licenses.mit;
+      maintainers = [ maintainers.zeratax ];
+    };
+  };
   llvm-org.lldb-vscode = llvmPackages_8.lldb;
 
   WakaTime.vscode-wakatime = callPackage ./wakatime {};
