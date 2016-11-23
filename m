From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] errbot-plugin-xmppbridge: init at 0.1.0
Date: Wed, 23 Nov 2016 17:17:40 +0000
Message-ID: <20659.patch.55e957fc2f28@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/55e957fc2f28673e219517e1dbad92e8defac2b3
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/errbot/plugins/xmppbridge.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/networking/errbot/plugins/xmppbridge.nix

diff --git a/pkgs/applications/networking/errbot/plugins/xmppbridge.nix b/pkgs/applications/networking/errbot/plugins/xmppbridge.nix
new file mode 100644
index 000000000000..68277267ae0a
--- /dev/null
+++ b/pkgs/applications/networking/errbot/plugins/xmppbridge.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "errbot-plugin-xmppbridge-${version}";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mayflower";
+    repo = "errbot-xmppbridge";
+    rev = version;
+    sha256 = "0lilkg9nfavw7blfj4qp5sngm459b8ngzy4zqlh41wmkm89czz0v";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/errbot/plugins/xmppbridge
+    cp xmppbridge.{plug,py} $out/share/errbot/plugins/xmppbridge
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An errbot plugin to bridge chatrooms to an XMPP server";
+    license = licenses.asl20;
+    maintainers = [ maintainers.globin ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bff60457031..22ce64a19f5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13116,6 +13116,7 @@ in
   errbot = callPackage ../applications/networking/errbot {
     pythonPackages = python3Packages;
   };
+  errbot-plugin-xmppbridge = callPackage ../applications/networking/errbot/plugins/xmppbridge.nix { };
 
   espeak-classic = callPackage ../applications/audio/espeak { };
 
