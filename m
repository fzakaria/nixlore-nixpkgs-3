From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] source2viewer-cli: fix build with .NET 11.0.1
Date: Sun, 20 Dec 2026 07:29:24 +0000
Message-ID: <604962.patch.8e22bc9975f3@nixpkgs.nixlore.dev>
In-Reply-To: <604962@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962/commits/8e22bc9975f3a42767a46ed57d4ce902bd7709ce
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/source2viewer-cli/package.nix | 7 +++++++
 pkgs/by-name/so/source2viewer-cli/update.sh   | 4 ++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index 5ced8bdbc5e8..713ca2dd590c 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -21,6 +21,13 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-EBvrqNHgfqw3umMkoVwSqoBt4Vr6spf/Z4h01nCOUbY=";
   };
 
+  # Upstream uses the .NET version bundled with the SDK, which would make
+  # deps.json outdated on every .NET update. Updated by update.sh.
+  postPatch = ''
+    substituteInPlace ValveResourceFormat/ValveResourceFormat.csproj \
+      --replace-fail '$(BundledNETCoreAppPackageVersion)' '11.0.0'
+  '';
+
   projectFile = "CLI/CLI.csproj";
   dotnet-sdk = dotnetCorePackages.sdk_11_0;
   dotnet-runtime = dotnetCorePackages.runtime_11_0;
diff --git a/pkgs/by-name/so/source2viewer-cli/update.sh b/pkgs/by-name/so/source2viewer-cli/update.sh
index 79954c1cb99c..8748bde298f0 100755
--- a/pkgs/by-name/so/source2viewer-cli/update.sh
+++ b/pkgs/by-name/so/source2viewer-cli/update.sh
@@ -16,6 +16,10 @@ if [[ $new_version == $old_version ]]; then
     exit 0
 fi
 
+dotnet_version=$(nix-instantiate --eval --raw -A source2viewer-cli.dotnet-runtime.version)
+
 [[ $new_version =~ ^[0-9]+\.[0-9]+$ ]] \
     && update-source-version source2viewer-cli "$new_version" \
+    && sed -i -E "s/(BundledNETCoreAppPackageVersion\)' ')[^']+/\1$dotnet_version/" "$pkg_file" \
+    && grep -qF "(BundledNETCoreAppPackageVersion)' '$dotnet_version'" "$pkg_file" \
     && $(nix-build -A source2viewer-cli.fetch-deps --no-out-link)
