From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gnome3.updateScript: implement commit feature
Date: Fri, 12 Apr 2019 19:26:26 +0000
Message-ID: <59372.patch.d18582290bf8@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372/commits/d18582290bf8812161a365268a2c770a3ee5aba8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/update.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/update.nix b/pkgs/desktops/gnome-3/update.nix
index 1bceddf77eb5..78cefdd0b0a7 100644
--- a/pkgs/desktops/gnome-3/update.nix
+++ b/pkgs/desktops/gnome-3/update.nix
@@ -21,6 +21,9 @@ let
     version_policy="$3"
     PATH=${lib.makeBinPath [ common-updater-scripts python ]}
     latest_tag=$(python "${./find-latest-version.py}" "$package_name" "$version_policy" "stable" ${upperBoundFlag})
-    update-source-version "$attr_path" "$latest_tag"
+    update-source-version "$attr_path" "$latest_tag" --print-changes
   '';
-in [ updateScript packageName attrPath versionPolicy ]
+in {
+  command = [ updateScript packageName attrPath versionPolicy ];
+  supportedFeatures = [ "commit" ];
+}
