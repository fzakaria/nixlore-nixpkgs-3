From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-chromecast: init at 0.0.11
Date: Sat, 27 Jul 2019 00:19:04 +0000
Message-ID: <65447.patch.56bb5fedb250@nixpkgs.nixlore.dev>
In-Reply-To: <65447@nixpkgs.nixlore.dev>
References: <65447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65447/commits/56bb5fedb2509f7dc19c679c737cce1761b60cee
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/go-chromecast/default.nix           | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/video/go-chromecast/default.nix

diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
new file mode 100644
index 000000000000..7a504c2abe35
--- /dev/null
+++ b/pkgs/applications/video/go-chromecast/default.nix
@@ -0,0 +1,21 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "go-chromecast";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "vishen";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "1p8yilg8iv66g2752ygvy0hzs46d6f92rn7jb7wxz9j216yz4gvj";
+  };
+  modSha256 = "01zmhrkgdfkf0ssd7mydf6lhqipwcqbm9bim5sayhms4bzbljaic";
+
+  meta = with lib; {
+    homepage = https://github.com/vishen/go-chromecast;
+    description = "cli for Google Chromecast, Home devices and Cast Groups";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8cae44ca89a..96d954e2ecfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18030,6 +18030,8 @@ in
 
   gr-osmosdr = callPackage ../applications/radio/gnuradio/osmosdr.nix { };
 
+  go-chromecast = callPackage ../applications/video/go-chromecast { };
+
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict { };
 
   gomuks = callPackage ../applications/networking/instant-messengers/gomuks { };
