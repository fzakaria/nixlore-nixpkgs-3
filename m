From: "Stefan Siegl" <stefan.siegl@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gn: fix sandbox build
Date: Sun, 24 Sep 2017 10:02:29 +0000
Message-ID: <29726.patch.24ab22bea89f@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726/commits/24ab22bea89f5a522c81ca5a7c78e73023ab4d30
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gn/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
index 99215c0818d4..5e7dd5214a04 100644
--- a/pkgs/development/tools/build-managers/gn/default.nix
+++ b/pkgs/development/tools/build-managers/gn/default.nix
@@ -44,6 +44,10 @@ in
     '';
 
     postPatch = ''
+      # Patch shebands (for sandbox build)
+      chmod u+w -R build
+      patchShebangs build
+
       # Patch out Chromium-bundled libevent
       chmod u+w tools/gn/bootstrap tools/gn/bootstrap/bootstrap.py
       sed -i -e '/static_libraries.*libevent/,/^ *\]\?[})]$/d' \
