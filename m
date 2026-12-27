From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildDotnetGlobalTool: lowercase package nugetName in update script
Date: Sun, 27 Dec 2026 21:36:40 +0000
Message-ID: <608232.patch.1eeeb283914a@nixpkgs.nixlore.dev>
In-Reply-To: <608232@nixpkgs.nixlore.dev>
References: <608232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608232/commits/1eeeb283914a18b49cfaaa3df263c68ad37ac3bb
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh b/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh
index e00fae9ace36..0c375d9d89fb 100755
--- a/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-global-tool/update.sh
@@ -11,6 +11,9 @@ nixeval() {
 }
 
 nugetName=$(nixeval "$attr.nupkg.pname")
+# the package name has to be lowercase here
+# https://learn.microsoft.com/en-us/nuget/api/package-base-address-resource#request-parameters
+nugetName=${nugetName,,}
 
 # always skip prerelease versions for now
 version=$(curl -fsSL "https://api.nuget.org/v3-flatcontainer/$nugetName/index.json" |
