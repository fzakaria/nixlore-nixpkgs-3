From: "Dustin Lacewell" <dlacewell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable darwin platforms for dotnetPackages.FSharpAutoComplete
Date: Sun, 22 Oct 2017 02:32:06 +0000
Message-ID: <30672.patch.89eb06f0f6e8@nixpkgs.nixlore.dev>
In-Reply-To: <30672@nixpkgs.nixlore.dev>
References: <30672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30672/commits/89eb06f0f6e8c6bf0ea4e9d6f35c716b4c4fa33b
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index fe3f89ef804e..5f9c63a69a9e 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -543,7 +543,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       homepage = https://github.com/fsharp/FSharp.AutoComplete;
       license = stdenv.lib.licenses.asl20;
       maintainers = with stdenv.lib.maintainers; [ obadz ];
-      platforms = with stdenv.lib.platforms; linux;
+      platforms = with stdenv.lib.platforms; linux ++ darwin;
     };
   };
 
@@ -570,7 +570,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       homepage = "http://fsharp.github.io/FSharp.Compiler.Service/";
       license = stdenv.lib.licenses.asl20;
       maintainers = with stdenv.lib.maintainers; [ obadz ];
-      platforms = with stdenv.lib.platforms; linux;
+      platforms = with stdenv.lib.platforms; linux ++ darwin;
     };
   };
 
@@ -839,7 +839,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       homepage = http://www.ndesk.org/Options;
       license = stdenv.lib.licenses.mit;
       maintainers = with stdenv.lib.maintainers; [ obadz ];
-      platforms = with stdenv.lib.platforms; linux;
+      platforms = with stdenv.lib.platforms; linux ++ darwin;
     };
   };
 
@@ -875,7 +875,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
       homepage = "http://www.newtonsoft.com/json";
       license = stdenv.lib.licenses.mit;
       maintainers = with stdenv.lib.maintainers; [ obadz ];
-      platforms = with stdenv.lib.platforms; linux;
+      platforms = with stdenv.lib.platforms; linux ++ darwin;
     };
   };
 
