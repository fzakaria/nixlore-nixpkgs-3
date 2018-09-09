From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 15:14:06 +0000
Message-ID: <46425.patch.f18c3c018804@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425/commits/f18c3c018804d66a33e61a26e89d0a9141b9fa32
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 3782fc33d6a6..1866e3529691 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -895,7 +895,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
        rm -rvf Tools
     '';
 
-    xBuildFiles = [ "Src/Newtonsoft.Json.sln" ];
+    xBuildFiles = [ "Src/Newtonsoft.Json/Newtonsoft.Json.csproj" ];
     outputFiles = [ "Src/Newtonsoft.Json/bin/Release/Net45/*" ];
 
     meta = {
