From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] asiosdk: init at 2.3
Date: Tue, 22 Sep 2015 22:01:27 +0000
Message-ID: <10006.patch.f17cefcc90ff@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006/commits/f17cefcc90ffdb27fec4f6456b27373316eeaee5
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/steinberg/asiosdk.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                  |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/steinberg/asiosdk.nix

diff --git a/pkgs/development/libraries/steinberg/asiosdk.nix b/pkgs/development/libraries/steinberg/asiosdk.nix
new file mode 100644
index 000000000000..f31bc6cf1e03
--- /dev/null
+++ b/pkgs/development/libraries/steinberg/asiosdk.nix
@@ -0,0 +1,10 @@
+{ requireFile, fetchzip }:
+
+fetchzip {
+  name = "asiosdk-2.3";
+  url = "file://" + requireFile {
+    url = http://www.steinberg.net/sdk_downloads/asiosdk2.3.zip;
+    sha256 = "16qvyfc5hnsy9pgzq3xgxmlm799rb6spcq2cg1lgajhlx4h508k9";
+  };
+  sha256 = "1nn8qaym1nyhz8w4s3w7cfyg01c8900qn1z1ncqpbz182zmr5hci";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aed68689f7d6..5010d985b165 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5879,6 +5879,8 @@ let
 
   asio = callPackage ../development/libraries/asio { };
 
+  asiosdk = callPackage ../development/libraries/steinberg/asiosdk.nix { };
+
   aspell = callPackage ../development/libraries/aspell { };
 
   aspellDicts = recurseIntoAttrs (callPackages ../development/libraries/aspell/dictionaries.nix {});
