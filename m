From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] syncthing: Install manpages
Date: Sun, 11 Feb 2018 08:58:29 +0000
Message-ID: <34831.patch.4e9114d047f6@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/4e9114d047f6f4301095a1b0323c024135490462
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index e41c8ceed82d..75465dfdcb56 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -25,6 +25,15 @@ stdenv.mkDerivation rec {
 
     install -Dm755 syncthing $out/bin/syncthing
 
+    # This installs man pages in the correct directory according to the suffix
+    # on the filename
+    for mf in man/*.[1-9]; do
+      mantype="$(echo "$mf" | awk -F"." '{print $NF}')"
+      mandir="$out/share/man/man$mantype"
+      mkdir -p "$mandir"
+      install -Dm644 "$mf" "$mandir/$(basename "$mf")"
+    done
+
   '' + lib.optionalString (stdenv.isLinux) ''
     substitute etc/linux-systemd/system/syncthing-resume.service \
                $out/lib/systemd/system/syncthing-resume.service \
