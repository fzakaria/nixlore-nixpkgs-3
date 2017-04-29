From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv-generic: add meta attributes checks
Date: Sat, 29 Apr 2017 08:11:48 +0000
Message-ID: <25318.patch.70049192432c@nixpkgs.nixlore.dev>
In-Reply-To: <25318@nixpkgs.nixlore.dev>
References: <25318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25318/commits/70049192432c9ecb42b91ee2730e4239048deeae
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index abb08dfb98cd..0f9223f6da59 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -230,6 +230,8 @@ let
         isBuildPythonPackage = platforms;
         schedulingPriority = str;
         downloadURLRegexp = str;
+        isFcitxEngine = bool;
+        isIbusEngine = bool;
       };
 
       checkMetaAttr = k: v:
